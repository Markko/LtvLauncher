/*
 * FLauncher
 * Copyright (C) 2021  Étienne Fesser
 *
 * This program is free software: you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation, either version 3 of the License, or
 * (at your option) any later version.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 * GNU General Public License for more details.
 *
 * You should have received a copy of the GNU General Public License
 * along with this program.  If not, see <https://www.gnu.org/licenses/>.
 */

import 'dart:async';
import 'dart:io';
import 'dart:collection';
import 'package:collection/collection.dart' as collection;
import 'package:shared_preferences/shared_preferences.dart';
import 'settings_service.dart';

import 'package:drift/drift.dart';
import 'package:flauncher/database.dart';
import 'package:flauncher/flauncher_channel.dart';
import 'package:flutter/foundation.dart' hide Category;
import 'package:pool/pool.dart';

import '../models/app.dart';
import '../models/category.dart';

class AppsService extends ChangeNotifier {
  final FLauncherChannel _fLauncherChannel;
  final FLauncherDatabase _database;
  final SettingsService? _settingsService;

  bool _initialized = false;

  /// Apps in the database that the last app query did not report.
  Set<String> _missingPackageNames = {};
  Timer? _missingAppsRetryTimer;

  /// When to query again while known apps are missing (a partial list right after boot).
  static const List<Duration> _missingAppsRetryDelays = [
    Duration(seconds: 30),
    Duration(minutes: 2),
  ];

  List<LauncherSection> _launcherSections = List.empty(growable: true);
  Map<String, App> _applications = Map();
  Map<String, Uint8List> _iconCache = Map();
  Map<String, Uint8List> _bannerCache = Map();

  /// Image requests in progress, so that a tile and the preloader share one.
  final Map<String, Future<Uint8List>> _iconRequests = {};
  final Map<String, Future<Uint8List>> _bannerRequests = {};

  /// Completes once the apps reported by Android have been merged into the saved ones.
  final Completer<void> _systemAppsLoaded = Completer();

  /// Saved apps that were not available in the last session, such as disabled ones. They are
  /// left out until Android reports them, so they do not flash up at every start.
  static const String _unavailableAppsKey = 'unavailable_apps';

  Map<int, Category> _categoriesById = Map();
  Map<String, Category>? _categoriesByNameCache;
  Category? _fallbackCategoryCache;

  void _invalidateCategoryCache() {
    _categoriesByNameCache = null;
    _fallbackCategoryCache = null;
  }

  // Cached SharedPreferences instance to avoid repeated disk I/O
  SharedPreferences? _prefs;
  Future<SharedPreferences> get _prefsAsync async {
    _prefs ??= await SharedPreferences.getInstance();
    return _prefs!;
  }

  bool get initialized => _initialized;

  String? _pendingReorderFocusPackage;
  int? _pendingReorderFocusCategoryId;
  int? _pendingReorderFocusIndex;
  String? get pendingReorderFocusPackage => _pendingReorderFocusPackage;
  int? get pendingReorderFocusCategoryId => _pendingReorderFocusCategoryId;
  int? get pendingReorderFocusIndex => _pendingReorderFocusIndex;
  void clearPendingReorderFocusPackage() {
    _pendingReorderFocusPackage = null;
    _pendingReorderFocusCategoryId = null;
    _pendingReorderFocusIndex = null;
  }

  void setPendingReorderFocus(String packageName, int categoryId, int index) {
    _pendingReorderFocusPackage = packageName;
    _pendingReorderFocusCategoryId = categoryId;
    _pendingReorderFocusIndex = index;
  }

  List<App> get applications => UnmodifiableListView(
      _applications.values.sortedBy((application) => application.name));

  List<LauncherSection> get launcherSections =>
      List.unmodifiable(_launcherSections);
  List<Category> get categories => _categoriesById.values
      .map((category) => category.unmodifiable())
      .toList(growable: false);
  SettingsService? get settingsService => _settingsService;

  AppsService(this._fLauncherChannel, this._database, [this._settingsService]) {
    _init();
  }

  Future<void> _init() async {
    // Asked first, because it is the slow part: the saved home screen is shown meanwhile.
    final Future<List<Map<dynamic, dynamic>>> systemApps =
        _fLauncherChannel.getApplications();
    try {
      final List<App> savedApps = await _showSavedState();
      await _refreshState(
          systemApps: systemApps,
          savedApps: savedApps,
          shouldNotifyListeners: false);
    } finally {
      _systemAppsLoaded.complete();
    }
    if (_database.wasCreated) {
      await _initDefaultCategories();
    } else {
      await _ensureTvAppsSectionOrder();
    }

    _fLauncherChannel.addAppsChangedListener((event) async {
      String? changedPackageName;
      if (event.containsKey('packageName')) {
        changedPackageName = event['packageName'];
      } else if (event.containsKey('activityInfo')) {
        changedPackageName = event['activityInfo']['packageName'];
      }

      if (changedPackageName != null) {
        _forgetImages(changedPackageName);
      }

      switch (event["action"]) {
        case "PACKAGE_ADDED":
        case "PACKAGE_CHANGED":
          Map<dynamic, dynamic> applicationInfo = event['activityInfo'];
          App newApp = App.fromSystem(applicationInfo);
          App? existingApp = _applications[newApp.packageName] ??
              (await _savedApps([newApp.packageName]))[newApp.packageName];
          await _database.persistApps([_buildAppCompanion(applicationInfo)]);

          if (existingApp != null) {
            _updateExistingApp(existingApp, newApp);
          } else {
            _applications[newApp.packageName] = newApp;
            final shouldAutoAdd = _settingsService?.autoAddNewApps ?? true;
            if (shouldAutoAdd) {
              final targetCategory =
                  _findTargetCategoryForNewApp(newApp.sideloaded);
              if (targetCategory != null) {
                await addToCategory(newApp, targetCategory,
                    shouldNotifyListeners: false);
              }
            }
          }
          break;
        case "PACKAGES_AVAILABLE":
          List<dynamic> applicationsInfo = event["activitiesInfo"];
          final Map<String, App> savedApps = await _savedApps(applicationsInfo
              .map((applicationInfo) => applicationInfo['packageName'] as String));
          await _database
              .persistApps((applicationsInfo).map(_buildAppCompanion));

          final Set<Category> categoriesToSort = {};
          for (Map<dynamic, dynamic> applicationInfo in applicationsInfo) {
            App newApp = App.fromSystem(applicationInfo);
            App? existingApp =
                _applications[newApp.packageName] ?? savedApps[newApp.packageName];

            if (existingApp != null) {
              _updateExistingApp(existingApp, newApp,
                  categoriesToSort: categoriesToSort);
            } else {
              _applications[newApp.packageName] = newApp;
            }
            _forgetImages(newApp.packageName);
          }
          categoriesToSort.forEach(sortCategory);
          break;
        case "PACKAGE_DISABLED":
          // The database rows stay, so the app returns to its sections when enabled.
          // Apps launched by an action (system Settings) have no start screen of their own.
          final App? disabled = _applications[event['packageName']];
          if (disabled == null || disabled.action != null) return;
          _applications.remove(disabled.packageName);
          _saveUnavailableApps(
              {...await _loadUnavailableApps(), disabled.packageName});
          for (int categoryId in disabled.categoryOrders.keys) {
            _categoriesById[categoryId]
                ?.applications
                .removeWhere((app) => app.packageName == disabled.packageName);
          }
          break;
        case "PACKAGE_REMOVED":
          String packageName = event['packageName'];
          await _database.deleteApps([packageName]);

          // Clear icon cache for removed app
          _forgetImages(packageName);

          App? application = _applications.remove(packageName);

          if (application != null) {
            for (int categoryId in application.categoryOrders.keys) {
              final category = _categoriesById[categoryId];
              if (category != null) {
                category.applications.remove(application);
              }
            }
          }
          break;
      }

      notifyListeners();
    });

    _initialized = true;
    notifyListeners();

    // Pre-cache icons for visible apps
    _preCacheIcons();

    _scheduleMissingAppsRetry(0);
  }

  void _scheduleMissingAppsRetry(int attempt) {
    if (_missingPackageNames.isEmpty) return;
    if (attempt >= _missingAppsRetryDelays.length) {
      _deleteUninstalledMissingApps();
      return;
    }
    _missingAppsRetryTimer =
        Timer(_missingAppsRetryDelays[attempt], () async {
      await _refreshState();
      _scheduleMissingAppsRetry(attempt + 1);
    });
  }

  /// Deletes the apps still missing after the retries that PackageManager confirms are not
  /// installed (uninstalled while the launcher was not running). The rest keep their sections.
  Future<void> _deleteUninstalledMissingApps() async {
    final List<String> uninstalled =
        await _fLauncherChannel.getUninstalledPackages(_missingPackageNames.toList());
    debugPrint('AppsService: still missing $_missingPackageNames, uninstalled $uninstalled');
    if (uninstalled.isEmpty) return;
    await _database.deleteApps(uninstalled);
    _missingPackageNames.removeAll(uninstalled);
  }

  @override
  void dispose() {
    _missingAppsRetryTimer?.cancel();
    super.dispose();
  }

  /// Saved copies, with their saved sections, of the given apps that are not in memory but are
  /// in the database. Used when apps missing from the last app query come back.
  Future<Map<String, App>> _savedApps(Iterable<String> packageNames) async {
    final Set<String> wanted =
        packageNames.where((pkg) => !_applications.containsKey(pkg)).toSet();
    if (wanted.isEmpty) return {};
    final Map<String, App> saved = {
      for (final App app in await _database.getApplications())
        if (wanted.contains(app.packageName)) app.packageName: app
    };
    if (saved.isEmpty) return saved;
    for (final AppCategory appCategory in await _database.getAppsCategories()) {
      saved[appCategory.appPackageName]?.categoryOrders[appCategory.categoryId] =
          appCategory.order;
    }
    return saved;
  }

  /// Loads the tile images of the apps on the home screen, in the order they are shown.
  Future<void> _preCacheIcons() async {
    final Set<String> packageNames = {
      for (final section in _launcherSections)
        if (section is Category)
          for (final app in section.applications) app.packageName
    };
    final pool = Pool(10);
    for (final packageName in packageNames) {
      // Don't await, let it run in background with concurrency limit
      pool.withResource(() async {
        // A tile shows the icon only when there is no banner.
        final banner = await getAppBanner(packageName);
        if (banner.isEmpty) await getAppIcon(packageName);
      });
    }
  }

  /// Pass [categoriesToSort] when updating many apps: touched categories are
  /// collected there for the caller to sort once, instead of once per app.
  void _updateExistingApp(App existingApp, App newApp,
      {Set<Category>? categoriesToSort}) {
    newApp.hidden = existingApp.hidden;
    newApp.lastLaunchedAt = existingApp.lastLaunchedAt;
    newApp.categoryOrders = Map.from(existingApp.categoryOrders);
    newApp.action ??= existingApp.action;

    for (int categoryId in newApp.categoryOrders.keys) {
      final category = _categoriesById[categoryId];
      if (category != null) {
        final index = category.applications
            .indexWhere((app) => app.packageName == newApp.packageName);
        if (newApp.hidden) {
          if (index != -1) {
            category.applications.removeAt(index);
          }
        } else {
          if (index != -1) {
            category.applications[index] = newApp;
          } else {
            category.applications.add(newApp);
          }
          if (categoriesToSort != null) {
            categoriesToSort.add(category);
          } else {
            sortCategory(category);
          }
        }
      }
    }
    _applications[newApp.packageName] = newApp;
  }

  AppsCompanion _buildAppCompanion(dynamic data) {
    String? version = data["version"];
    if (version == null) {
      version = "";
    }

    return AppsCompanion(
        packageName: Value(data["packageName"]),
        name: Value(data["name"]),
        version: Value(version),
        hidden: const Value.absent());
  }

  Future<void> _initDefaultCategories() {
    final tvApplications = _applications.values
        .where((application) => application.sideloaded == false);
    final nonTvApplications = _applications.values
        .where((application) => application.sideloaded == true);

    return _database.transaction(() async {
      int tvCategoryId = await addCategory("TV Apps",
          type: CategoryType.grid, shouldNotifyListeners: false);
      if (tvApplications.isNotEmpty) {
        Category tvAppsCategory = _categoriesById[tvCategoryId]!;
        await addAllToCategory(tvApplications, tvAppsCategory,
            shouldNotifyListeners: false);
      }

      int nonTvCategoryId = await addCategory(
        "Non-TV Apps",
        shouldNotifyListeners: false,
      );
      if (nonTvApplications.isNotEmpty) {
        Category nonTvAppsCategory = _categoriesById[nonTvCategoryId]!;
        await addAllToCategory(nonTvApplications, nonTvAppsCategory,
            shouldNotifyListeners: false);
      }

      await addCategory("Favorites", shouldNotifyListeners: false);
    });
  }

  /// Ensures that "TV Apps" section is placed above "Non-TV Apps" section by default.
  /// This fixes existing installs where "Non-TV Apps" was previously created at order 0.
  Future<void> _ensureTvAppsSectionOrder() async {
    final prefs = await _prefsAsync;
    const migrationKey = "tv_apps_section_order_default_v1";
    if (prefs.getBool(migrationKey) == true) {
      return;
    }

    int tvAppsIndex = -1;
    int nonTvAppsIndex = -1;

    for (int i = 0; i < _launcherSections.length; i++) {
      final section = _launcherSections[i];
      if (section is Category) {
        final name = section.name.toLowerCase();
        if (name == "tv apps" || name == "tv applications") {
          tvAppsIndex = i;
        } else if (name == "non-tv apps" || name == "non-tv applications") {
          nonTvAppsIndex = i;
        }
      }
    }

    if (tvAppsIndex != -1 &&
        nonTvAppsIndex != -1 &&
        tvAppsIndex > nonTvAppsIndex) {
      final tvAppsSection = _launcherSections.removeAt(tvAppsIndex);
      _launcherSections.insert(nonTvAppsIndex, tvAppsSection);
      await persistSectionsOrder();
      notifyListeners();
    }

    await prefs.setBool(migrationKey, true);
  }

  Future<void> refreshState() => _refreshState(shouldNotifyListeners: true);

  /// Shows the home screen as it was saved, without waiting for Android to list the apps.
  /// [_refreshState] corrects it afterwards. Returns the saved apps.
  Future<List<App>> _showSavedState() async {
    final List<App> apps = await _database.getApplications();
    if (_database.wasCreated || apps.isEmpty) return apps;

    final Set<String> unavailable = await _loadUnavailableApps();
    await _loadSections(
        apps.where((app) => !unavailable.contains(app.packageName)));
    for (final Category category in _categoriesById.values) {
      sortCategory(category);
    }
    _initialized = true;
    notifyListeners();
    return apps;
  }

  Future<Set<String>> _loadUnavailableApps() async =>
      ((await _prefsAsync).getStringList(_unavailableAppsKey) ?? const [])
          .toSet();

  Future<void> _saveUnavailableApps(Set<String> packageNames) async {
    if (setEquals(packageNames, await _loadUnavailableApps())) return;
    await (await _prefsAsync)
        .setStringList(_unavailableAppsKey, packageNames.toList());
  }

  /// Replaces the sections and apps in memory with the saved ones, limited to [apps].
  /// Returns the packages that have a saved section.
  Future<Set<String>> _loadSections(Iterable<App> apps) async {
    final (appsCategories, categories, spacers) = await (
      _database.getAppsCategories(),
      _database.getCategories(),
      _database.getLauncherSpacers(),
    ).wait;

    _applications = {for (final app in apps) app.packageName: app};
    _categoriesById = {
      for (final category in categories)
        category.id: category..applications.clear()
    };
    _invalidateCategoryCache();

    _launcherSections = [...categories, ...spacers]
      ..sort((ls0, ls1) => ls0.order.compareTo(ls1.order));

    for (final AppCategory appCategory in appsCategories) {
      final App? app = _applications[appCategory.appPackageName];
      final Category? category = _categoriesById[appCategory.categoryId];
      if (app == null || category == null) continue;
      app.categoryOrders[category.id] = appCategory.order;
      if (!app.hidden) category.applications.add(app);
    }
    return {for (final entry in appsCategories) entry.appPackageName};
  }

  Future<void> _refreshState({
    Future<List<Map<dynamic, dynamic>>>? systemApps,
    List<App>? savedApps,
    bool shouldNotifyListeners = true,
  }) async {
    // Read the database only afterwards: the user can change it during this wait.
    final List<Map<dynamic, dynamic>> appsFromSystem =
        await (systemApps ?? _fLauncherChannel.getApplications());
    Iterable<MapEntry<String, (Map, AppsCompanion)>> appEntries =
        appsFromSystem.map((appFromSystem) => new MapEntry(
            appFromSystem['packageName'],
            (appFromSystem, _buildAppCompanion(appFromSystem))));
    Map<String, (Map, AppsCompanion)> appsFromSystemByPackageName =
        Map.fromEntries(appEntries);

    List<App> appsFromDatabaseBefore =
        savedApps ?? await _database.getApplications();
    final Set<String> knownPackageNames =
        appsFromDatabaseBefore.map((a) => a.packageName).toSet();

    // Known apps missing from this query keep their rows and sections. Right after boot, some
    // TVs report only part of the installed apps (#178); deleting them here lost their sections
    // for good. Uninstalls are deleted by the PACKAGE_REMOVED event instead.
    _missingPackageNames = knownPackageNames
        .where((pkg) => !appsFromSystemByPackageName.containsKey(pkg))
        .toSet();
    if (_missingPackageNames.isNotEmpty) {
      debugPrint('AppsService: app query missed known apps $_missingPackageNames');
    }

    await _database.transaction(() async {
      await _database.persistApps(
          appsFromSystemByPackageName.values.map((record) => record.$2));
    });

    // An empty list means the query failed, which says nothing about single apps.
    if (appsFromSystem.isNotEmpty) {
      await _saveUnavailableApps(_missingPackageNames);
    }

    final List<App> appsFromDatabase = await _database.getApplications();
    final Set<String> packagesWithSection = await _loadSections(
        appsFromDatabase.where((application) => appsFromSystemByPackageName
            .containsKey(application.packageName)));

    final List<App> newAppsToCategorize = [];

    for (App application in _applications.values) {
      final Map applicationFromSystem =
          appsFromSystemByPackageName[application.packageName]!.$1;
      if (applicationFromSystem.containsKey('action')) {
        application.action = applicationFromSystem['action'];
      }
      if (applicationFromSystem.containsKey('sideloaded')) {
        application.sideloaded = applicationFromSystem['sideloaded'];
      }

      // This app was newly installed while the launcher was offline or rebooting.
      // Existing apps with zero categories were intentionally removed by the user.
      if (_categoriesById.isNotEmpty &&
          !packagesWithSection.contains(application.packageName) &&
          !knownPackageNames.contains(application.packageName) &&
          (_settingsService?.autoAddNewApps ?? true)) {
        newAppsToCategorize.add(application);
      }
    }

    if (newAppsToCategorize.isNotEmpty) {
      await _assignCategoriesForNewApps(newAppsToCategorize);
    }

    for (Category category in _categoriesById.values) {
      sortCategory(category);
    }

    if (shouldNotifyListeners) {
      notifyListeners();
    }
  }

  void sortCategory(Category category) {
    if (category.sort == CategorySort.alphabetical) {
      category.applications
          .sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
    } else if (category.sort == CategorySort.lastUsed) {
      category.applications.sort((a, b) {
        final aTime =
            a.lastLaunchedAt ?? DateTime.fromMillisecondsSinceEpoch(0);
        final bTime =
            b.lastLaunchedAt ?? DateTime.fromMillisecondsSinceEpoch(0);
        return bTime.compareTo(aTime); // Descending (newest first)
      });
    } else {
      category.applications.sort((a, b) {
        final aOrder = a.categoryOrders[category.id] ?? double.infinity;
        final bOrder = b.categoryOrders[category.id] ?? double.infinity;
        if (aOrder == bOrder) {
          return a.packageName.compareTo(b.packageName);
        }
        return aOrder.compareTo(bOrder);
      });
    }
  }

  /// Assigns persisted category membership and manual order for newly installed apps
  /// that are missing AppsCategories rows.
  Future<void> _assignCategoriesForNewApps(Iterable<App> newApps) async {
    if (newApps.isEmpty || _categoriesById.isEmpty) {
      return;
    }

    final Map<int, List<App>> appsByCategoryId = {};
    for (final app in newApps) {
      final targetCategory = _findTargetCategoryForNewApp(app.sideloaded);
      if (targetCategory == null) {
        continue;
      }
      (appsByCategoryId[targetCategory.id] ??= []).add(app);
    }

    final List<AppsCategoriesCompanion> batch = [];
    for (final entry in appsByCategoryId.entries) {
      final category = _categoriesById[entry.key];
      if (category == null) {
        continue;
      }

      final sortedApps = List<App>.from(entry.value)
        ..sort((a, b) => a.packageName.compareTo(b.packageName));
      int nextOrder = await _database.nextAppCategoryOrder(category.id) ?? 0;

      for (final app in sortedApps) {
        batch.add(AppsCategoriesCompanion.insert(
          categoryId: category.id,
          appPackageName: app.packageName,
          order: nextOrder,
        ));
        app.categoryOrders[category.id] = nextOrder;
        if (!app.hidden) {
          category.applications.add(app);
        }
        nextOrder++;
      }
    }

    if (batch.isNotEmpty) {
      await _database.insertAppsCategories(batch);
    }
  }

  /// Finds the appropriate category for a newly installed app.
  /// Returns "TV Apps" for TV apps, "Non-TV Apps" for sideloaded apps,
  /// or falls back to first non-Favorites category if defaults don't exist.
  Category? _findTargetCategoryForNewApp(bool isSideloaded) {
    if (_categoriesById.isEmpty) return null;

    if (_categoriesByNameCache == null) {
      _categoriesByNameCache = {};
      for (var c in _categoriesById.values) {
        _categoriesByNameCache!.putIfAbsent(c.name.toLowerCase(), () => c);
      }
      // No fallback when only Favorites is left: apps must not be dumped there (#220).
      _fallbackCategoryCache = _categoriesById.values
          .firstWhereOrNull((c) => c.name.toLowerCase() != 'favorites');
    }

    final targetName = isSideloaded ? "non-tv apps" : "tv apps";
    return _categoriesByNameCache![targetName] ?? _fallbackCategoryCache;
  }

  /// The image from [cache], or else from [load], which runs once for simultaneous callers.
  Future<Uint8List> _cachedImage(
    String packageName,
    Map<String, Uint8List> cache,
    Map<String, Future<Uint8List>> requests,
    Future<Uint8List> Function(String packageName) load, {
    required bool cacheEmpty,
  }) async {
    final Uint8List? cached = cache[packageName];
    if (cached != null) return cached;

    final Future<Uint8List> request = requests[packageName] ??= load(packageName);
    try {
      final Uint8List bytes = await request;
      // Not when the image was forgotten in the meantime: these bytes are out of date.
      if (identical(requests[packageName], request) &&
          (cacheEmpty || bytes.isNotEmpty)) {
        cache[packageName] = bytes;
      }
      return bytes;
    } finally {
      if (identical(requests[packageName], request)) {
        requests.remove(packageName);
      }
    }
  }

  void _forgetImages(String packageName) {
    _iconCache.remove(packageName);
    _iconRequests.remove(packageName);
    _bannerCache.remove(packageName);
    _bannerRequests.remove(packageName);
  }

  /// Empty is cached too (most apps without a banner never get one); package
  /// events clear the entry.
  Future<Uint8List> getAppBanner(String packageName) => _cachedImage(
      packageName, _bannerCache, _bannerRequests, _loadAppBanner,
      cacheEmpty: true);

  Future<Uint8List> _loadAppBanner(String packageName) async {
    try {
      final prefs = await _prefsAsync;
      final customBannerPath = prefs.getString('custom_banner_$packageName');
      if (customBannerPath != null) {
        final file = File(customBannerPath);
        if (await file.exists()) {
          return await file.readAsBytes();
        }
      }
    } on FileSystemException {
      // File was deleted between check and read - clear stale reference
      final prefs = await _prefsAsync;
      await prefs.remove('custom_banner_$packageName');
    } catch (_) {
      // Ignore other errors reading custom banner
    }

    return _fLauncherChannel.getApplicationBanner(packageName);
  }

  void _customBannerChanged(String packageName) {
    _bannerCache.remove(packageName);
    _bannerRequests.remove(packageName);
    _applications[packageName]?.imageRevision++;
    notifyListeners();
  }

  Future<void> setCustomAppBanner(String packageName, String imagePath) async {
    final prefs = await _prefsAsync;
    await prefs.setString('custom_banner_$packageName', imagePath);
    _customBannerChanged(packageName);
  }

  Future<void> removeCustomAppBanner(String packageName) async {
    final prefs = await _prefsAsync;
    final customBannerPath = prefs.getString('custom_banner_$packageName');
    if (customBannerPath != null) {
      try {
        await File(customBannerPath).delete();
      } catch (_) {
        // Ignore file deletion errors
      }
    }
    await prefs.remove('custom_banner_$packageName');
    _customBannerChanged(packageName);
  }

  Future<bool> hasCustomBanner(String packageName) async {
    final prefs = await _prefsAsync;
    return prefs.containsKey('custom_banner_$packageName');
  }

  App? getApp(String packageName) => _applications[packageName];

  Future<Uint8List> getAppIcon(String packageName) => _cachedImage(packageName,
      _iconCache, _iconRequests, _fLauncherChannel.getApplicationIcon,
      cacheEmpty: false);

  Future<void> launchApp(App app) async {
    // Whether an app needs an action to launch is not saved, only reported by Android.
    if (!_systemAppsLoaded.isCompleted) {
      await _systemAppsLoaded.future;
      app = _applications[app.packageName] ?? app;
    }

    // The app opens first; the bookkeeping must not hold it up.
    final Future<void> launch = app.action == null
        ? _fLauncherChannel.launchApp(app.packageName)
        : _fLauncherChannel.launchActivityFromAction(app.action!);
    await Future.wait([launch, _recordLaunch(app)]);
  }

  Future<void> _recordLaunch(App app) async {
    app.lastLaunchedAt = DateTime.now();
    await _database.updateApp(app.packageName,
        AppsCompanion(lastLaunchedAt: Value(app.lastLaunchedAt)));
    for (final category in _categoriesById.values) {
      if (category.sort == CategorySort.lastUsed) {
        sortCategory(category);
      }
    }
    notifyListeners();
  }

  Future<void> openAppInfo(App app) =>
      _fLauncherChannel.openAppInfo(app.packageName);

  Future<void> uninstallApp(App app) =>
      _fLauncherChannel.uninstallApp(app.packageName);

  Future<void> openSettings() => _fLauncherChannel.openSettings();

  Future<bool> isDefaultLauncher() => _fLauncherChannel.isDefaultLauncher();

  Future<void> startAmbientMode() => _fLauncherChannel.startAmbientMode();

  Future<void> addToCategory(App app, Category category,
      {bool shouldNotifyListeners = true}) async {
    await addAllToCategory([app], category,
        shouldNotifyListeners: shouldNotifyListeners);
  }

  Future<void> addAllToCategory(Iterable<App> apps, Category category,
      {bool shouldNotifyListeners = true}) async {
    if (apps.isEmpty) return;

    final categoryFound = _categoriesById[category.id];
    if (categoryFound == null) return;

    int nextOrder = await _database.nextAppCategoryOrder(categoryFound.id) ?? 0;
    List<AppsCategoriesCompanion> batch = [];

    for (final app in apps) {
      batch.add(AppsCategoriesCompanion.insert(
        categoryId: categoryFound.id,
        appPackageName: app.packageName,
        order: nextOrder,
      ));
      app.categoryOrders[categoryFound.id] = nextOrder;
      // Category lists hold visible apps only; showApplication adds the rest.
      if (!app.hidden) categoryFound.applications.add(app);
      nextOrder++;
    }

    await _database.insertAppsCategories(batch);

    sortCategory(
        categoryFound); // also for new apps, which arrive without notify
    if (shouldNotifyListeners) {
      notifyListeners();
    }
  }

  Future<void> removeFromCategory(App application, Category category) async {
    await _database.deleteAppCategory(category.id, application.packageName);
    final categoryFound = _categoriesById[category.id];
    if (categoryFound != null) {
      application.categoryOrders.remove(categoryFound.id);
      categoryFound.applications.remove(application);

      notifyListeners();
    }
  }

  /// Auto-populates a category based on its special name
  /// For TV Apps: adds all non-sideloaded apps
  /// For Non-TV Apps: adds all sideloaded apps
  Future<void> autoPopulateCategory(Category category) async {
    // Get the actual category from internal map
    if (!_categoriesById.containsKey(category.id)) {
      return;
    }
    Category actualCategory = _categoriesById[category.id]!;

    Iterable<App> appsToAdd;

    switch (actualCategory.name) {
      case 'TV Apps':
        appsToAdd =
            _applications.values.where((app) => !app.sideloaded && !app.hidden);
        break;
      case 'Non-TV Apps':
        appsToAdd =
            _applications.values.where((app) => app.sideloaded && !app.hidden);
        break;
      default:
        return; // Not a special category
    }

    await addAllToCategory(appsToAdd, actualCategory);
  }

  // === FAVORITES METHODS ===

  /// Gets the Favorites category, creating it if it doesn't exist
  Future<Category> getOrCreateFavoritesCategory() async {
    // Look for existing Favorites category
    Category? favorites = _categoriesById.values
        .firstWhereOrNull((category) => category.name == 'Favorites');

    if (favorites != null) {
      return favorites;
    }

    // Create Favorites category if it doesn't exist
    int categoryId =
        await addCategory('Favorites', shouldNotifyListeners: false);
    return _categoriesById[categoryId]!;
  }

  /// Checks if an app is in the Favorites category
  bool isAppInFavorites(App app) {
    Category? favorites = _categoriesById.values
        .firstWhereOrNull((category) => category.name == 'Favorites');

    if (favorites == null) {
      return false;
    }

    return favorites.applications.any((a) => a.packageName == app.packageName);
  }

  /// Adds an app to Favorites
  Future<void> addToFavorites(App app) async {
    Category favorites = await getOrCreateFavoritesCategory();

    // Check if already in favorites
    if (!favorites.applications.any((a) => a.packageName == app.packageName)) {
      await addToCategory(app, favorites);
    }
  }

  /// Removes an app from Favorites
  Future<void> removeFromFavorites(App app) async {
    Category? favorites = _categoriesById.values
        .firstWhereOrNull((category) => category.name == 'Favorites');

    if (favorites != null) {
      await removeFromCategory(app, favorites);
    }
  }

  /// Toggles an app in/out of Favorites
  Future<void> toggleFavorite(App app) async {
    if (isAppInFavorites(app)) {
      await removeFromFavorites(app);
    } else {
      await addToFavorites(app);
    }
  }

  Future<void> saveApplicationOrderInCategory(Category category) async {
    if (!_categoriesById.containsKey(category.id)) {
      return;
    }

    Category categoryFound = _categoriesById[category.id]!;
    List<App> applications = categoryFound.applications;
    List<AppsCategoriesCompanion> orderedAppCategories = [];

    for (int i = 0; i < applications.length; ++i) {
      applications[i].categoryOrders[categoryFound.id] = i;
      orderedAppCategories.add(AppsCategoriesCompanion(
        categoryId: Value(categoryFound.id),
        appPackageName: Value(applications[i].packageName),
        order: Value(i),
      ));
    }
    await _database.replaceAppsCategories(orderedAppCategories);
    notifyListeners();
  }

  void reorderApplication(Category category, int oldIndex, int newIndex) {
    if (!_categoriesById.containsKey(category.id)) {
      return;
    }
    Category categoryFound = _categoriesById[category.id]!;
    List<App> applications = categoryFound.applications;
    App application = applications.removeAt(oldIndex);
    applications.insert(newIndex, application);

    notifyListeners();
  }

  void cancelReorderApplication(Category category) {
    if (!_categoriesById.containsKey(category.id)) {
      return;
    }
    Category categoryFound = _categoriesById[category.id]!;
    sortCategory(categoryFound);
    notifyListeners();
  }

  Future<int> addCategory(String categoryName,
      {CategorySort sort = Category.Sort,
      CategoryType type = Category.Type,
      int columnsCount = Category.ColumnsCount,
      int rowHeight = Category.RowHeight,
      bool shouldNotifyListeners = true}) async {
    int order = _launcherSections.length;
    final newCategoryId = await _database.insertCategory(
        CategoriesCompanion.insert(
            name: categoryName,
            order: order,
            sort: Value(sort),
            type: Value(type),
            columnsCount: Value(columnsCount),
            rowHeight: Value(rowHeight)));

    Category newCategory = Category(
        id: newCategoryId,
        name: categoryName,
        sort: sort,
        type: type,
        columnsCount: columnsCount,
        rowHeight: rowHeight,
        order: order);

    _categoriesById[newCategoryId] = newCategory;
    _invalidateCategoryCache();
    _launcherSections.add(newCategory);

    if (shouldNotifyListeners) {
      notifyListeners();
    }

    return newCategoryId;
  }

  Future<void> updateCategory(int categoryId, String name, CategorySort sort,
      CategoryType type, int columnsCount, int rowHeight,
      {bool shouldNotifyListeners = true}) async {
    Category? category = _categoriesById[categoryId];
    assert(category != null);

    await _database.updateCategory(
        categoryId,
        CategoriesCompanion(
            name: Value(name),
            sort: Value(sort),
            type: Value(type),
            columnsCount: Value(columnsCount),
            rowHeight: Value(rowHeight)));

    CategorySort oldSort = category!.sort;

    category.name = name;
    _invalidateCategoryCache();
    category.sort = sort;
    category.type = type;
    category.columnsCount = columnsCount;
    category.rowHeight = rowHeight;

    if (oldSort != sort) {
      sortCategory(category);
    }

    if (shouldNotifyListeners) {
      notifyListeners();
    }
  }

  Future<void> addSpacer(int height) async {
    int order = launcherSections.length;
    int spacerId = await _database.insertSpacer(
        LauncherSpacersCompanion.insert(height: height, order: order));

    _launcherSections
        .add(LauncherSpacer(id: spacerId, height: height, order: order));

    notifyListeners();
  }

  Future<void> updateSpacerHeight(LauncherSpacer spacer, int height) async {
    await _database.updateSpacer(
        spacer.id, LauncherSpacersCompanion(height: Value(height)));

    spacer.height = height;
    notifyListeners();
  }

  Future<void> renameCategory(Category category, String categoryName) async {
    await _database.updateCategory(
        category.id, CategoriesCompanion(name: Value(categoryName)));

    final categoryFound = _categoriesById[category.id];
    if (categoryFound != null) {
      categoryFound.name = categoryName;
      _invalidateCategoryCache();
      notifyListeners();
    }
  }

  Future<void> deleteSection(int index) async {
    assert(index < _launcherSections.length);

    LauncherSection section = _launcherSections[index];
    if (section is Category) {
      // section.applications leaves hidden apps out, but they need a new home too.
      final appsInCategory = [
        ...section.applications,
        ..._applications.values.where(
            (app) => app.hidden && app.categoryOrders.containsKey(section.id)),
      ];
      for (final app in appsInCategory) {
        app.categoryOrders.remove(section.id);
      }

      // Drop it first, or it can be picked as its own fallback.
      _categoriesById.remove(section.id);
      _invalidateCategoryCache();

      final Map<Category, List<App>> fallbackGroups = {};
      for (final app in appsInCategory) {
        final hasOtherCategories =
            app.categoryOrders.keys.any(_categoriesById.containsKey);
        if (!hasOtherCategories) {
          final targetCategory = _findTargetCategoryForNewApp(app.sideloaded);
          if (targetCategory != null) {
            (fallbackGroups[targetCategory] ??= []).add(app);
          }
        }
      }

      for (final entry in fallbackGroups.entries) {
        await addAllToCategory(entry.value, entry.key,
            shouldNotifyListeners: false);
      }

      await _database.deleteCategory(section.id);
    } else {
      await _database.deleteSpacer(section.id);
    }

    _launcherSections.removeAt(index);

    notifyListeners();
  }

  void moveSectionInMemory(int oldIndex, int newIndex) {
    if (oldIndex < 0 ||
        oldIndex >= _launcherSections.length ||
        newIndex < 0 ||
        newIndex >= _launcherSections.length) return;

    final section = _launcherSections.removeAt(oldIndex);
    _launcherSections.insert(newIndex, section);
    notifyListeners();
  }

  Future<void> persistSectionsOrder() async {
    List<CategoriesCompanion> orderedCategories = [];
    List<LauncherSpacersCompanion> orderedSpacers = [];

    for (int i = 0; i < _launcherSections.length; ++i) {
      LauncherSection section = _launcherSections[i];
      // Update the order property on the object itself
      if (section is Category)
        section.order = i;
      else if (section is LauncherSpacer) section.order = i;

      if (section is Category) {
        orderedCategories
            .add(CategoriesCompanion(id: Value(section.id), order: Value(i)));
      } else {
        orderedSpacers.add(
            LauncherSpacersCompanion(id: Value(section.id), order: Value(i)));
      }
    }

    await Future.wait([
      _database.updateCategories(orderedCategories),
      _database.updateSpacers(orderedSpacers)
    ]);
  }

  Future<void> moveSection(int oldIndex, int newIndex) async {
    moveSectionInMemory(oldIndex, newIndex);
    await persistSectionsOrder();
  }

  Future<void> hideApplication(App application) async {
    await _database.updateApp(
        application.packageName, const AppsCompanion(hidden: Value(true)));

    final applicationFound = _applications[application.packageName];
    if (applicationFound != null) {
      applicationFound.hidden = true;

      for (int categoryId in applicationFound.categoryOrders.keys) {
        final category = _categoriesById[categoryId];
        if (category != null) {
          category.applications.removeWhere((application0) =>
              application0.packageName == application.packageName);
        }
      }

      notifyListeners();
    }
  }

  Future<void> showApplication(App application) async {
    await _database.updateApp(
        application.packageName, const AppsCompanion(hidden: Value(false)));

    final applicationFound = _applications[application.packageName];
    if (applicationFound != null) {
      applicationFound.hidden = false;

      for (int categoryId in application.categoryOrders.keys) {
        final category = _categoriesById[categoryId];
        if (category != null) {
          category.applications.add(application);
          sortCategory(category);
        }
      }

      notifyListeners();
    }
  }

  Future<void> setCategoryType(Category category, CategoryType type,
      {bool shouldNotifyListeners = true}) async {
    await _database.updateCategory(
        category.id, CategoriesCompanion(type: Value(type)));

    final categoryFound = _categoriesById[category.id];
    if (categoryFound != null) {
      categoryFound.type = type;

      if (shouldNotifyListeners) {
        notifyListeners();
      }
    }
  }

  Future<void> setCategorySort(Category category, CategorySort sort) async {
    await _database.updateCategory(
        category.id, CategoriesCompanion(sort: Value(sort)));
    final categoryFound = _categoriesById[category.id];
    if (categoryFound != null) {
      categoryFound.sort = sort;
      sortCategory(categoryFound);

      notifyListeners();
    }
  }

  Future<void> setCategoryColumnsCount(
      Category category, int columnsCount) async {
    await _database.updateCategory(
        category.id, CategoriesCompanion(columnsCount: Value(columnsCount)));

    final categoryFound = _categoriesById[category.id];
    if (categoryFound != null) {
      categoryFound.columnsCount = columnsCount;

      notifyListeners();
    }
  }

  Future<void> setCategoryRowHeight(Category category, int rowHeight) async {
    await _database.updateCategory(
        category.id, CategoriesCompanion(rowHeight: Value(rowHeight)));

    final categoryFound = _categoriesById[category.id];
    if (categoryFound != null) {
      categoryFound.rowHeight = rowHeight;
      notifyListeners();
    }
  }
}
