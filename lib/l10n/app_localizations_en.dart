// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get aboutFlauncher => 'About LTvLauncher';

  @override
  String get addCategory => 'Add category';

  @override
  String get addSection => 'Add section';

  @override
  String get alphabetical => 'Alphabetical';

  @override
  String get appCardHighlightAnimation => 'App card highlight animation';

  @override
  String get appInfo => 'Application info';

  @override
  String get appKeyClick => 'Click sound on key press';

  @override
  String get applications => 'Applications';

  @override
  String get autoHideAppBar => 'Automatically hide status bar';

  @override
  String get backButtonAction => 'Back button action';

  @override
  String get category => 'Category';

  @override
  String get categories => 'Categories';

  @override
  String get columnCount => 'Column count';

  @override
  String get date => 'Date';

  @override
  String get dateAndTimeFormat => 'Date and time format';

  @override
  String get delete => 'Delete';

  @override
  String get dialogOptionBackButtonActionDoNothing => 'Do nothing';

  @override
  String get dialogOptionBackButtonActionShowScreensaver => 'Show screensaver';

  @override
  String get dialogOptionBackButtonActionShowClock => 'Show clock';

  @override
  String get dialogTextNoFileExplorer =>
      'Please install a file explorer in order to pick a picture.';

  @override
  String disambiguateCategoryTitle(String title) {
    return '$title (Category)';
  }

  @override
  String get gradient => 'Gradient';

  @override
  String get favoriteApps => 'Favorite Apps';

  @override
  String get grid => 'Grid';

  @override
  String get height => 'Height';

  @override
  String get hide => 'Hide';

  @override
  String get hiddenApplications => 'Hidden Apps';

  @override
  String get launcherSections => 'Sections';

  @override
  String get layout => 'Layout';

  @override
  String get loading => 'Loading';

  @override
  String get manual => 'Manual';

  @override
  String get modifySection => 'Modify section';

  @override
  String get mustNotBeEmpty => 'Must not be empty';

  @override
  String get name => 'Name';

  @override
  String get newSection => 'New section';

  @override
  String get nonTvApplications => 'Non-TV Apps';

  @override
  String get open => 'Open';

  @override
  String get picture => 'Picture';

  @override
  String removeFrom(String name) {
    return 'Remove from $name';
  }

  @override
  String get renameCategory => 'Rename category';

  @override
  String get reorder => 'Reorder';

  @override
  String get row => 'Row';

  @override
  String get rowHeight => 'Row height';

  @override
  String get save => 'Save';

  @override
  String get spacer => 'Spacer';

  @override
  String get statusBar => 'Status bar';

  @override
  String get settings => 'Settings';

  @override
  String get show => 'Show';

  @override
  String get showCategoryTitles => 'Show category titles';

  @override
  String get showCategoryAppCount => 'Show app count in categories';

  @override
  String get themes => 'Themes';

  @override
  String get hideHighlightOutlineOnHomescreen =>
      'Hide highlight outline on homescreen';

  @override
  String get appSelectorTransitionAnimation =>
      'App selector transition animation';

  @override
  String get sort => 'Sort';

  @override
  String get systemSettings => 'System settings';

  @override
  String get textEmptyCategory => 'This category is empty.';

  @override
  String get time => 'Time';

  @override
  String get tvApplications => 'TV Apps';

  @override
  String get type => 'Type';

  @override
  String get uninstall => 'Uninstall';

  @override
  String get wallpaper => 'Wallpaper';

  @override
  String get withEllipsisAddTo => 'Add to...';

  @override
  String get timeBasedWallpaper => 'Time based wallpaper';

  @override
  String get pickDayWallpaper => 'Pick day wallpaper';

  @override
  String get pickNightWallpaper => 'Pick night wallpaper';

  @override
  String get accessibility => 'Accessibility';

  @override
  String get defaultLauncherIsDefault => 'LTvLauncher is the default launcher';

  @override
  String get defaultLauncherNotDefault =>
      'LTvLauncher is not the default launcher';

  @override
  String get setAsDefaultLauncher => 'Set as default launcher';

  @override
  String get defaultLauncherDescription =>
      'When set as the default launcher, the Home button will always return to LTvLauncher. The TV will also boot directly into LTvLauncher.';

  @override
  String get inputs => 'Inputs';

  @override
  String get inputSources => 'Input Sources';

  @override
  String get backupAndRestore => 'Backup & Restore';

  @override
  String get exportBackup => 'Export Backup';

  @override
  String get importBackup => 'Import Backup';

  @override
  String exportSuccess(String path) {
    return 'Backup exported successfully to $path';
  }

  @override
  String get importSuccess => 'Backup imported successfully';

  @override
  String get importConfirm =>
      'Are you sure you want to import the backup? This will overwrite your current settings and layout.';

  @override
  String get noBackupFiles => 'No backup files found';

  @override
  String importError(String error) {
    return 'Failed to import backup: $error';
  }

  @override
  String exportError(String error) {
    return 'Failed to export backup: $error';
  }

  @override
  String get shareBackup => 'Share Backup';

  @override
  String get notificationBell => 'Notification Bell';

  @override
  String get autoHideNotificationBell => 'Auto-hide Notification Bell';

  @override
  String get continueWatching => 'Continue Watching';

  @override
  String get showContinueWatchingOnHome => 'Show Continue Watching on Home';

  @override
  String get permissionDeniedContinueWatching =>
      'Permission required to show Continue Watching';

  @override
  String get interface => 'Interface';

  @override
  String get system => 'System';

  @override
  String get accentColor => 'Accent Color';

  @override
  String get miscellaneous => 'Miscellaneous';

  @override
  String get screensaverSettings => 'Screensaver Settings';

  @override
  String get screensaverClockStyle => 'Screensaver Clock Style';

  @override
  String get screensaverAnimation => 'Screensaver Animation';

  @override
  String get screensaverAnimationBounce => 'DVD Bounce';

  @override
  String get screensaverAnimationBounceSubtitle =>
      'Classic floating DVD logo bounce with wall color shifts';

  @override
  String get screensaverAnimationFade => 'Minimal Fade';

  @override
  String get screensaverAnimationFadeSubtitle =>
      'Smooth fade out and in at new positions';

  @override
  String get screensaverAnimationScatter => 'Character Scatter';

  @override
  String get screensaverAnimationScatterSubtitle =>
      'Playful bouncing characters';

  @override
  String get dataUsagePeriod => 'Data Usage Period';

  @override
  String get notificationAccess => 'Notification Access';

  @override
  String get granted => 'Granted';

  @override
  String get permissionRequired => 'Permission Required';

  @override
  String get systemWidePopupAlert => 'System-wide Popup Alert';

  @override
  String get overlayPermissionRequired => 'Overlay Permission Required';

  @override
  String get enabled => 'Enabled';

  @override
  String get disabled => 'Disabled';

  @override
  String get showAppNamesBelowIcons => 'Show App Names Below Icons';

  @override
  String get dataUsage => 'Data Usage';

  @override
  String get networkIndicator => 'Network Indicator';

  @override
  String get homeButtonFix => 'Home Button Fix (Google TV)';

  @override
  String get startOnBoot => 'Start on boot (Google TV / Fire TV)';

  @override
  String get appLanguage => 'Language';

  @override
  String get systemDefault => 'System Default';

  @override
  String get english => 'English';

  @override
  String get spanish => 'Spanish';

  @override
  String get ukrainian => 'Ukrainian';

  @override
  String get chinese => 'Chinese';

  @override
  String get french => 'French';

  @override
  String get german => 'German';

  @override
  String get japanese => 'Japanese';

  @override
  String get portuguese => 'Portuguese';

  @override
  String get russian => 'Russian';

  @override
  String get italian => 'Italian';

  @override
  String get hindi => 'Hindi';

  @override
  String get korean => 'Korean';

  @override
  String get arabic => 'Arabic';

  @override
  String get turkish => 'Turkish';

  @override
  String get slovenian => 'Slovenian';

  @override
  String get hebrew => 'Hebrew';

  @override
  String get hidePersistentNotifications => 'Hide Persistent Notifications';

  @override
  String get blockedNotificationApps => 'Blocked Apps';

  @override
  String get blockAppNotifications => 'Block Notifications';

  @override
  String get unblockAppNotifications => 'Unblock Notifications';

  @override
  String get noBlockedApps => 'No blocked apps';

  @override
  String get persistentNotification => 'Persistent';

  @override
  String get unblockAll => 'Unblock All';

  @override
  String get weather => 'Weather';

  @override
  String get showWeatherWarnings => 'Show Weather & Rain Warnings';

  @override
  String get temperatureUnit => 'Temperature Unit';

  @override
  String get celsius => 'Celsius (°C)';

  @override
  String get fahrenheit => 'Fahrenheit (°F)';

  @override
  String get breezyWeatherSetupHint =>
      'Install Breezy Weather and enable \'Local data sharing\' / \'Gadgetbridge\' in its settings to see weather and rain warnings.';

  @override
  String get displayAndScreensaver => 'Display & Screensaver';

  @override
  String get notifications => 'Notifications';

  @override
  String get continueWatchingDescription =>
      'Show recently watched movies and TV shows from supported apps on your home screen';

  @override
  String get requestPermission => 'Request Permission';

  @override
  String get dismiss => 'Dismiss';

  @override
  String get openApp => 'Open';

  @override
  String get noBlockedAppsDesc =>
      'All applications are currently allowed to show notifications';

  @override
  String get notificationsAllowed => 'Notifications Allowed';

  @override
  String get notificationsBlocked => 'Notifications Blocked';

  @override
  String get dpadDismissHint => 'Left: Dismiss • OK: Options';

  @override
  String get dpadOptionsHint => 'OK: Options';

  @override
  String get autoAddNewApps => 'Add newly installed apps to launcher';

  @override
  String get whatsNew => 'What\'s new';

  @override
  String get supportUs => 'Support us';

  @override
  String get gotIt => 'Got it';

  @override
  String get chineseTraditional => 'Chinese (Traditional)';

  @override
  String get clockSize => 'Clock size';

  @override
  String get addToFavorites => 'Add to Favorites';

  @override
  String get removeFromFavorites => 'Remove from Favorites';

  @override
  String get setCustomBanner => 'Set custom banner';

  @override
  String get clearCustomBanner => 'Clear custom banner';

  @override
  String setBannerError(String error) {
    return 'Failed to set banner: $error';
  }

  @override
  String clearBannerError(String error) {
    return 'Failed to clear banner: $error';
  }

  @override
  String get grantUsagePermission => 'Grant usage permission';

  @override
  String get daily => 'Daily';

  @override
  String get weekly => 'Weekly';

  @override
  String get monthly => 'Monthly';

  @override
  String get optionDefault => 'Default';

  @override
  String get styleMinimal => 'Minimal';

  @override
  String get stylePremium => 'Premium';

  @override
  String get styleGlow => 'Glow';

  @override
  String get styleSquircle => 'Squircle';

  @override
  String get styleClassic => 'Classic';

  @override
  String get styleCapsule => 'Capsule';

  @override
  String get styleBold => 'Bold';

  @override
  String get styleRetro => 'Retro';

  @override
  String get styleElegant => 'Elegant';

  @override
  String get styleNeon => 'Neon';

  @override
  String get stylePixel => 'Pixel';

  @override
  String get styleDigital => 'Digital';

  @override
  String get clockMinimalDescription => 'Thin, elegant font';

  @override
  String get clockBoldDescription => 'Thick, highly visible font';

  @override
  String get clockRetroDescription => 'Monospaced, retro terminal style';

  @override
  String get clockElegantDescription => 'Classic serif typeface';

  @override
  String get clockNeonDescription => 'Ultra-thin, glowing style';

  @override
  String get clockPixelDescription => 'Bold monospaced, arcade feel';

  @override
  String get clockDigitalDescription => 'Clean monospaced display';

  @override
  String get clearAll => 'Clear all';

  @override
  String get allCaughtUp => 'All caught up!';

  @override
  String get noInputs => 'No inputs detected';

  @override
  String get sectionsReorderHint =>
      'Select with ◄ / ► then use ▲ / ▼ to reorder';

  @override
  String get noApplicationsFound => 'No applications found';

  @override
  String get lastUsed => 'Last used';

  @override
  String get customName => 'Custom name';

  @override
  String get customOption => 'Custom...';

  @override
  String homeButtonFixHint(String setting) {
    return 'If you are using Google TV, enable \"$setting\" to make the Home button open this launcher.';
  }

  @override
  String get selectedAccent => 'Selected accent';

  @override
  String hideAllFrom(String name) {
    return 'Hide all from $name';
  }

  @override
  String get playResume => 'Play / Resume';

  @override
  String get cardSize => 'Card size';

  @override
  String get maximumItems => 'Maximum items';

  @override
  String get hideNearlyFinished => 'Hide nearly finished';

  @override
  String get playbackProgressBar => 'Playback progress bar';

  @override
  String get playbackPercentage => 'Playback percentage';

  @override
  String get episodeDetails => 'Episode & video details';

  @override
  String get continueWatchingApps => 'Apps with Continue Watching';

  @override
  String blockedCount(int count) {
    return '$count blocked';
  }

  @override
  String get manage => 'Manage';

  @override
  String get restoreHiddenPrograms => 'Restore hidden programs';

  @override
  String hiddenCount(int count) {
    return '$count hidden';
  }

  @override
  String get hiddenProgramsRestored => 'All hidden programs restored';

  @override
  String get unlimited => 'Unlimited';

  @override
  String itemsCount(int count) {
    return '$count items';
  }

  @override
  String get off => 'Off';

  @override
  String get watchNextAccess => 'Watch Next access';

  @override
  String maxItemsDescription(int count) {
    return 'Display up to $count recent items';
  }

  @override
  String get unlimitedDescription => 'Display all available items';

  @override
  String hideThresholdDescription(int percent) {
    return 'Hide items watched past $percent%';
  }

  @override
  String get hideThresholdOffDescription =>
      'Show all items regardless of progress';

  @override
  String get blockedFromContinueWatching => 'Blocked from Continue Watching';

  @override
  String get allAppsAllowedDescription =>
      'All supported apps can show items in Continue Watching.';

  @override
  String get unblock => 'Unblock';

  @override
  String get activeAppsDescription =>
      'Apps currently providing Continue Watching items on your home screen';

  @override
  String get noActiveApps =>
      'No apps are currently providing Continue Watching items. When supported apps add items, they will appear here.';

  @override
  String get allInstalledApps => 'All installed apps';

  @override
  String get allInstalledAppsDescription =>
      'Turn off to block an app from adding items to Continue Watching';

  @override
  String get blocked => 'Blocked';

  @override
  String get allowed => 'Allowed';

  @override
  String deleteSectionTitle(String name) {
    return 'Delete \"$name\"?';
  }

  @override
  String get deleteSectionDescription =>
      'The section is removed from the home screen. Your apps stay installed.';

  @override
  String emptySectionHint(String action) {
    return 'Hold OK on an app and choose \"$action\" to add it here.';
  }

  @override
  String get colorPurple => 'Purple';

  @override
  String get colorTeal => 'Teal';

  @override
  String get colorBlue => 'Blue';

  @override
  String get colorOrange => 'Orange';

  @override
  String get colorPink => 'Pink';

  @override
  String get colorGreen => 'Green';

  @override
  String get colorWhite => 'White';

  @override
  String get colorYellow => 'Yellow';

  @override
  String get colorRed => 'Red';

  @override
  String get colorCyan => 'Cyan';

  @override
  String get colorIndigo => 'Indigo';

  @override
  String get colorLime => 'Lime';

  @override
  String get colorAmber => 'Amber';

  @override
  String get colorRose => 'Rose';

  @override
  String get colorIceBlue => 'Ice blue';
}
