import 'dart:typed_data';

import 'package:flauncher/flauncher.dart';
import 'package:flauncher/flauncher_channel.dart';
import 'package:flauncher/gradients.dart';
import 'package:flauncher/l10n/app_localizations.dart';
import 'package:flauncher/models/app.dart';
import 'package:flauncher/models/category.dart';
import 'package:flauncher/providers/apps_service.dart';
import 'package:flauncher/providers/launcher_state.dart';
import 'package:flauncher/providers/network_service.dart';
import 'package:flauncher/providers/notifications_service.dart';
import 'package:flauncher/providers/settings_service.dart';
import 'package:flauncher/providers/tv_inputs_service.dart';
import 'package:flauncher/providers/wallpaper_service.dart';
import 'package:flauncher/providers/watch_next_service.dart';
import 'package:flauncher/providers/weather_service.dart';
import 'package:flauncher/widgets/app_card.dart';
import 'package:flauncher/widgets/card_focus_style.dart';
import 'package:flutter/foundation.dart' hide Category;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:transparent_image/transparent_image.dart';

import 'mocks.dart';
import 'mocks.mocks.dart';

/// The mock does not keep listeners; these tests are about what a change rebuilds.
class _AppsService extends MockAppsService {
  final _Notifier _notifier = _Notifier();

  @override
  void addListener(VoidCallback? listener) => _notifier.addListener(listener!);

  @override
  void removeListener(VoidCallback? listener) => _notifier.removeListener(listener!);

  @override
  void notifyListeners() => _notifier.notify();
}

class _Notifier extends ChangeNotifier {
  void notify() => notifyListeners();
}

void main() {
  late _AppsService appsService;
  late List<Category> sections;

  Category category(String name, CategoryType type, int count) => Category(id: name.hashCode, name: name, type: type)
    ..applications.addAll([for (var i = 0; i < count; i++) fakeApp(packageName: '$name.$i', name: '$name $i')]);

  Future<void> pumpHome(WidgetTester tester, {int spacerHeight = 0}) async {
    tester.view.physicalSize = const Size(1920, 1080);
    tester.view.devicePixelRatio = 2.0;
    addTearDown(tester.view.reset);
    // The test font is much wider than Roboto.
    tester.platformDispatcher.textScaleFactorTestValue = 0.5;
    addTearDown(tester.platformDispatcher.clearAllTestValues);

    SharedPreferences.setMockInitialValues({});
    final settings = SettingsService(await SharedPreferences.getInstance());
    final wallpaper = MockWallpaperService();
    when(wallpaper.gradient).thenReturn(FLauncherGradients.greatWhale);
    when(wallpaper.wallpaper).thenReturn(null);
    final inputs = MockTvInputsService();
    when(inputs.hasInputs).thenReturn(false);
    final notifications = MockNotificationsService();
    when(notifications.getNotificationCount(any)).thenReturn(0);
    when(notifications.hasPermission).thenReturn(false);
    final watchNext = MockWatchNextService();
    when(watchNext.programs).thenReturn([]);
    final weather = MockWeatherService();
    when(weather.hasWeather).thenReturn(false);

    appsService = _AppsService();
    when(appsService.initialized).thenReturn(true);
    when(appsService.launcherSections).thenAnswer((_) => [
          sections.first,
          LauncherSpacer(id: 1, height: spacerHeight),
          ...sections.skip(1),
          LauncherSpacer(id: 2, height: spacerHeight),
        ]);
    when(appsService.getAppBanner(any)).thenAnswer((_) async => kTransparentImage);
    when(appsService.pendingReorderFocusPackage).thenReturn(null);

    await tester.pumpWidget(MultiProvider(
      providers: [
        ChangeNotifierProvider<SettingsService>.value(value: settings),
        ChangeNotifierProvider<WallpaperService>.value(value: wallpaper),
        ChangeNotifierProvider<AppsService>.value(value: appsService),
        ChangeNotifierProvider<TvInputsService>.value(value: inputs),
        ChangeNotifierProvider<NotificationsService>.value(value: notifications),
        ChangeNotifierProvider<WatchNextService>.value(value: watchNext),
        ChangeNotifierProvider<WeatherService>.value(value: weather),
        ChangeNotifierProvider(create: (_) => LauncherState()),
        ChangeNotifierProvider(create: (_) => NetworkService(FLauncherChannel())),
      ],
      child: const MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: FLauncher(),
      ),
    ));
    await tester.pumpAndSettle();
  }

  String? focusedApp() =>
      FocusManager.instance.primaryFocus?.context?.findAncestorWidgetOfExactType<AppCard>()?.application.packageName;

  Future<void> press(WidgetTester tester, LogicalKeyboardKey key) async {
    await tester.sendKeyEvent(key);
    await tester.pump(const Duration(milliseconds: 16));
    await tester.pump(const Duration(milliseconds: 84));
  }

  Future<List<Type>> rebuiltBy(WidgetTester tester, VoidCallback change) async {
    final List<Type> rebuilt = [];
    debugOnRebuildDirtyWidget = (element, _) => rebuilt.add(element.widget.runtimeType);
    change();
    await tester.pumpAndSettle();
    debugOnRebuildDirtyWidget = null;
    return rebuilt;
  }

  testWidgets('a big grid builds only the tiles near the screen, and the D-pad reaches all rows', (tester) async {
    sections = [
      category('grid', CategoryType.grid, 120),
      category('row', CategoryType.row, 8),
      category('second', CategoryType.grid, 30),
    ];
    await pumpHome(tester);
    expect(find.byType(AppCard, skipOffstage: false).evaluate().length, lessThan(90));
    expect(focusedApp(), 'grid.0');

    final List<String?> down = [focusedApp()];
    for (var i = 0; i < 25; i++) {
      await press(tester, LogicalKeyboardKey.arrowDown);
      down.add(focusedApp());
    }
    expect(down, [
      for (var row = 0; row < 20; row++) 'grid.${row * 6}',
      'row.0',
      for (var row = 0; row < 5; row++) 'second.${row * 6}',
    ]);
    await tester.pumpAndSettle();
    final focused = tester.getRect(find.byWidgetPredicate((w) => w is AppCard && w.application.packageName == 'second.24'));
    expect(focused.top, greaterThan(0));
    expect(focused.bottom, lessThanOrEqualTo(540));

    for (var i = 24; i >= 0; i--) {
      await press(tester, LogicalKeyboardKey.arrowUp);
      expect(focusedApp(), down[i]);
    }
  });

  testWidgets('up goes to the previous row, not to the status bar, when that row is above the screen', (tester) async {
    sections = [category('top', CategoryType.row, 3), category('bottom', CategoryType.row, 3)];
    await pumpHome(tester, spacerHeight: 300);
    await press(tester, LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(focusedApp(), 'bottom.0');

    await press(tester, LogicalKeyboardKey.arrowUp);
    expect(focusedApp(), 'top.0');
  });

  testWidgets('the list keeps moving while a direction key is held', (tester) async {
    sections = [category('row', CategoryType.row, 60)];
    await pumpHome(tester);
    final row = tester
        .stateList<ScrollableState>(find.byType(Scrollable))
        .firstWhere((state) => state.axisDirection == AxisDirection.right);

    final List<double> steps = [];
    for (var i = 0; i < 20; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      for (var frame = 0; frame < 6; frame++) {
        final before = row.position.pixels;
        await tester.pump(const Duration(milliseconds: 16));
        if (i >= 8) steps.add(row.position.pixels - before);
      }
    }
    final average = steps.reduce((a, b) => a + b) / steps.length;
    expect(steps.every((step) => step > average * 0.6 && step < average * 1.4), isTrue, reason: '$steps');

    // It ends with the focused tile in the middle.
    await tester.pumpAndSettle();
    final focused = tester.getCenter(find.byWidgetPredicate((w) => w is AppCard && w.application.packageName == focusedApp()));
    expect(focused.dx, moreOrLessEquals(480, epsilon: 2));
  });

  testWidgets('a change rebuilds only the sections that look different', (tester) async {
    sections = [category('a', CategoryType.grid, 6), category('b', CategoryType.row, 5)];
    await pumpHome(tester);

    expect(await rebuiltBy(tester, appsService.notifyListeners), isNot(contains(AppCard)));

    final rebuilt = await rebuiltBy(tester, () {
      sections[1].applications.removeAt(0);
      appsService.notifyListeners();
    });
    expect(rebuilt.where((type) => type == AppCard).length, lessThanOrEqualTo(5));
    expect(find.byType(AppCard), findsNWidgets(10));
  });

  testWidgets('a tile reloads its image after an update or a new banner', (tester) async {
    sections = [category('a', CategoryType.grid, 3)];
    await pumpHome(tester);
    clearInteractions(appsService);

    sections[0].applications[1].imageRevision++;
    appsService.notifyListeners();
    await tester.pumpAndSettle();
    verify(appsService.getAppBanner('a.1')).called(1);
    verifyNever(appsService.getAppBanner('a.0'));

    sections[0].applications[2] = fakeApp(packageName: 'a.2', name: 'Updated');
    appsService.notifyListeners();
    await tester.pumpAndSettle();
    verify(appsService.getAppBanner('a.2')).called(1);
  });

  testWidgets('the focused tile is highlighted, also when it was built before the first key press', (tester) async {
    sections = [category('grid', CategoryType.grid, 12), category('row', CategoryType.row, 5)];
    await pumpHome(tester);
    // Android starts in touch mode, which shows no highlight until a key is pressed.
    expect(FocusManager.instance.highlightMode, FocusHighlightMode.touch);

    List<String> highlighted() => [
          for (final card in find.byType(AppCard).evaluate())
            if (tester
                .widget<CardFocusOutline>(
                    find.descendant(of: find.byWidget(card.widget), matching: find.byType(CardFocusOutline)))
                .visible)
              (card.widget as AppCard).application.packageName,
        ];

    for (final (key, app) in [
      (LogicalKeyboardKey.arrowRight, 'grid.1'),
      (LogicalKeyboardKey.arrowDown, 'grid.7'),
      (LogicalKeyboardKey.arrowLeft, 'grid.6'),
      (LogicalKeyboardKey.arrowDown, 'row.0'),
    ]) {
      await press(tester, key);
      expect(focusedApp(), app);
      expect(highlighted(), [app]);
    }
  });

  testWidgets('the highlight pulse stops, and starts again on the next tile', (tester) async {
    sections = [category('a', CategoryType.grid, 3)];
    await pumpHome(tester);
    // The first key also makes the highlight visible in tests.
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump(const Duration(seconds: 1));
    expect(tester.binding.hasScheduledFrame, isTrue);
    await tester.pump(const Duration(seconds: 6));
    await tester.pump();
    expect(tester.binding.hasScheduledFrame, isFalse);

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump(const Duration(seconds: 1));
    expect(tester.binding.hasScheduledFrame, isTrue);
  });

  testWidgets('reordering follows the app to another grid row', (tester) async {
    sections = [category('a', CategoryType.grid, 14)];
    await pumpHome(tester);
    when(appsService.reorderApplication(any, any, any)).thenAnswer((call) {
      final apps = sections[0].applications;
      final App app = apps.removeAt(call.positionalArguments[1] as int);
      apps.insert(call.positionalArguments[2] as int, app);
      appsService.notifyListeners();
    });
    when(appsService.isAppInFavorites(any)).thenReturn(false);
    when(appsService.hasCustomBanner(any)).thenAnswer((_) async => false);
    when(appsService.getAppIcon(any)).thenAnswer((_) async => Uint8List(0));

    await tester.longPress(find.byKey(const ValueKey('a.0')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Reorder'));
    await tester.pumpAndSettle();

    // Two presses before the next frame must both move the same app.
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    sleepReal();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(sections[0].applications.indexWhere((app) => app.packageName == 'a.0'), 7);
    expect(focusedApp(), 'a.0');
  });
}

/// Moves closer than 50 ms apart are ignored, measured on the real clock.
void sleepReal() {
  final watch = Stopwatch()..start();
  while (watch.elapsedMilliseconds < 60) {}
}
