import 'package:flauncher/flauncher_channel.dart';
import 'package:flauncher/gradients.dart';
import 'package:flauncher/l10n/app_localizations.dart';
import 'package:flauncher/providers/apps_service.dart';
import 'package:flauncher/providers/notifications_service.dart';
import 'package:flauncher/providers/settings_service.dart';
import 'package:flauncher/providers/wallpaper_service.dart';
import 'package:flauncher/providers/watch_next_service.dart';
import 'package:flauncher/widgets/settings/accent_color_page.dart';
import 'package:flauncher/widgets/settings/app_details_page.dart';
import 'package:flauncher/widgets/settings/app_language_page.dart';
import 'package:flauncher/widgets/settings/applications_panel_page.dart';
import 'package:flauncher/widgets/settings/back_button_action_page.dart';
import 'package:flauncher/widgets/settings/clock_size_page.dart';
import 'package:flauncher/widgets/settings/continue_watching_apps_page.dart';
import 'package:flauncher/widgets/settings/continue_watching_card_size_page.dart';
import 'package:flauncher/widgets/settings/continue_watching_hide_threshold_page.dart';
import 'package:flauncher/widgets/settings/continue_watching_max_items_page.dart';
import 'package:flauncher/widgets/settings/continue_watching_settings_page.dart';
import 'package:flauncher/widgets/settings/data_usage_period_page.dart';
import 'package:flauncher/widgets/settings/date_time_format_page.dart';
import 'package:flauncher/widgets/settings/display_settings_page.dart';
import 'package:flauncher/widgets/settings/general_settings_page.dart';
import 'package:flauncher/widgets/settings/gradient_panel_page.dart';
import 'package:flauncher/widgets/settings/interface_settings_page.dart';
import 'package:flauncher/widgets/settings/launcher_section_panel_page.dart';
import 'package:flauncher/widgets/settings/launcher_sections_panel_page.dart';
import 'package:flauncher/widgets/settings/misc_panel_page.dart';
import 'package:flauncher/widgets/settings/screensaver_animation_page.dart';
import 'package:flauncher/widgets/settings/screensaver_clock_style_page.dart';
import 'package:flauncher/widgets/settings/settings_panel_page.dart';
import 'package:flauncher/widgets/settings/status_bar_panel_page.dart';
import 'package:flauncher/widgets/settings/themes_page.dart';
import 'package:flauncher/widgets/settings/wallpaper_panel_page.dart';
import 'package:flauncher/models/category.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:transparent_image/transparent_image.dart';

import '../../mocks.dart';
import '../../mocks.mocks.dart';

/// With a remote there is no other way to see where you are, so every page opens with an item focused.
void main() {
  final app = fakeApp(packageName: 'app.one', name: 'One');

  Future<void> pumpPage(WidgetTester tester, Widget page, {Map<String, Object> prefs = const {}}) async {
    tester.view.physicalSize = const Size(1920, 1080);
    tester.view.devicePixelRatio = 2.0;
    addTearDown(tester.view.reset);
    // The test font is much wider than Roboto.
    tester.platformDispatcher.textScaleFactorTestValue = 0.5;
    addTearDown(tester.platformDispatcher.clearAllTestValues);

    SharedPreferences.setMockInitialValues(prefs);
    final settings = SettingsService(await SharedPreferences.getInstance());
    final apps = MockAppsService();
    when(apps.applications).thenReturn([app]);
    when(apps.categories).thenReturn([]);
    when(apps.launcherSections).thenReturn([
      fakeCategory(name: 'TV Apps'),
      LauncherSpacer(id: 1, height: 10),
    ]);
    when(apps.isAppInFavorites(any)).thenReturn(false);
    when(apps.getApp(any)).thenReturn(app);
    when(apps.getAppIcon(any)).thenAnswer((_) async => kTransparentImage);
    final wallpaper = MockWallpaperService();
    when(wallpaper.gradient).thenReturn(FLauncherGradients.greatWhale);
    final watchNext = MockWatchNextService();
    when(watchNext.programs).thenReturn([]);
    when(watchNext.hasPermission).thenReturn(true);

    await tester.pumpWidget(MultiProvider(
      providers: [
        ChangeNotifierProvider<SettingsService>.value(value: settings),
        ChangeNotifierProvider<AppsService>.value(value: apps),
        ChangeNotifierProvider<WallpaperService>.value(value: wallpaper),
        ChangeNotifierProvider<WatchNextService>.value(value: watchNext),
        ChangeNotifierProvider(create: (_) => NotificationsService(FLauncherChannel())),
      ],
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: SizedBox(width: 360, child: page)),
      ),
    ));
    await tester.pumpAndSettle();
  }

  void expectItemFocused() {
    final focus = FocusManager.instance.primaryFocus;
    expect(focus, isNotNull);
    expect(focus, isNot(isA<FocusScopeNode>()), reason: 'nothing is focused');
  }

  final Map<String, Widget Function()> pages = {
    'settings': () => const SettingsPanelPage(),
    'applications': () => const ApplicationsPanelPage(),
    'app details': () => AppDetailsPage(application: app),
    'interface': () => const InterfaceSettingsPage(),
    'sections': () => LauncherSectionsPanelPage(),
    'new section': () => LauncherSectionPanelPage(),
    'modify section': () => LauncherSectionPanelPage(sectionIndex: 0),
    'modify spacer': () => LauncherSectionPanelPage(sectionIndex: 1),
    'continue watching': () => const ContinueWatchingSettingsPage(),
    'continue watching apps': () => const ContinueWatchingAppsPage(),
    'continue watching card size': () => const ContinueWatchingCardSizePage(),
    'continue watching maximum': () => const ContinueWatchingMaxItemsPage(),
    'continue watching threshold': () => const ContinueWatchingHideThresholdPage(),
    'themes': () => const ThemesPage(),
    'accent color': () => const AccentColorPage(),
    'wallpaper': () => WallpaperPanelPage(),
    'gradient': () => GradientPanelPage(),
    'status bar': () => StatusBarPanelPage(),
    'clock size': () => const ClockSizePage(),
    'date and time': () => const DateTimeFormatPage(),
    'miscellaneous': () => const MiscPanelPage(),
    'display': () => const DisplaySettingsPage(),
    'clock style': () => const ScreensaverClockStylePage(),
    'screensaver animation': () => const ScreensaverAnimationPage(),
    'system': () => GeneralSettingsPage(),
    'language': () => const AppLanguagePage(),
    'back button': () => BackButtonActionPage(),
    'data usage': () => DataUsagePeriodPage(),
  };
  for (final MapEntry(key: name, value: page) in pages.entries) {
    testWidgets('$name opens with an item focused', (tester) async {
      await pumpPage(tester, page());
      expectItemFocused();
    });
  }

  testWidgets('continue watching apps opens on the first blocked app', (tester) async {
    await pumpPage(tester, const ContinueWatchingAppsPage(), prefs: {
      'hidden_watch_next_packages': ['app.gone'],
    });
    expectItemFocused();
  });
}
