// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get aboutFlauncher => 'Über LTvLauncher';

  @override
  String get addCategory => 'Kategorie hinzufügen';

  @override
  String get addSection => 'Abschnitt hinzufügen';

  @override
  String get alphabetical => 'Alphabetisch';

  @override
  String get appCardHighlightAnimation => 'App-Karten-Hervorhebungsanimation';

  @override
  String get appInfo => 'App-Info';

  @override
  String get appKeyClick => 'Klickgeräusch bei Tastendruck';

  @override
  String get applications => 'Anwendungen';

  @override
  String get autoHideAppBar => 'Statusleiste automatisch ausblenden';

  @override
  String get backButtonAction => 'Aktion der Zurücktaste';

  @override
  String get category => 'Kategorie';

  @override
  String get categories => 'Kategorien';

  @override
  String get columnCount => 'Spaltenanzahl';

  @override
  String get date => 'Datum';

  @override
  String get dateAndTimeFormat => 'Datums- und Zeitformat';

  @override
  String get delete => 'Löschen';

  @override
  String get dialogOptionBackButtonActionDoNothing => 'Nichts tun';

  @override
  String get dialogOptionBackButtonActionShowScreensaver =>
      'Bildschirmschoner anzeigen';

  @override
  String get dialogOptionBackButtonActionShowClock => 'Uhr anzeigen';

  @override
  String get dialogTextNoFileExplorer =>
      'Bitte installieren Sie einen Dateimanager, um ein Bild auszuwählen.';

  @override
  String disambiguateCategoryTitle(String title) {
    return '$title (Kategorie)';
  }

  @override
  String get gradient => 'Farbverlauf';

  @override
  String get favoriteApps => 'Lieblings-Apps';

  @override
  String get grid => 'Raster';

  @override
  String get height => 'Höhe';

  @override
  String get hide => 'Ausblenden';

  @override
  String get hiddenApplications => 'Ausgeblendete Apps';

  @override
  String get launcherSections => 'Abschnitte';

  @override
  String get layout => 'Layout';

  @override
  String get loading => 'Wird geladen';

  @override
  String get manual => 'Manuell';

  @override
  String get modifySection => 'Abschnitt ändern';

  @override
  String get mustNotBeEmpty => 'Darf nicht leer sein';

  @override
  String get name => 'Name';

  @override
  String get newSection => 'Neuer Abschnitt';

  @override
  String get nonTvApplications => 'Nicht-TV-Apps';

  @override
  String get open => 'Öffnen';

  @override
  String get picture => 'Bild';

  @override
  String removeFrom(String name) {
    return 'Entfernen aus $name';
  }

  @override
  String get renameCategory => 'Kategorie umbenennen';

  @override
  String get reorder => 'Neu anordnen';

  @override
  String get row => 'Zeile';

  @override
  String get rowHeight => 'Zeilenhöhe';

  @override
  String get save => 'Speichern';

  @override
  String get spacer => 'Abstandshalter';

  @override
  String get statusBar => 'Statusleiste';

  @override
  String get settings => 'Einstellungen';

  @override
  String get show => 'Anzeigen';

  @override
  String get showCategoryTitles => 'Kategorietitel anzeigen';

  @override
  String get showCategoryAppCount => 'App-Anzahl in Kategorien anzeigen';

  @override
  String get themes => 'Designs';

  @override
  String get hideHighlightOutlineOnHomescreen =>
      'Hervorhebungskontur auf dem Startbildschirm ausblenden';

  @override
  String get appSelectorTransitionAnimation => 'App-Auswahl-Übergangsanimation';

  @override
  String get sort => 'Sortieren';

  @override
  String get systemSettings => 'Systemeinstellungen';

  @override
  String get textEmptyCategory => 'Diese Kategorie ist leer.';

  @override
  String get time => 'Zeit';

  @override
  String get tvApplications => 'TV-Apps';

  @override
  String get type => 'Typ';

  @override
  String get uninstall => 'Deinstallieren';

  @override
  String get wallpaper => 'Hintergrundbild';

  @override
  String get withEllipsisAddTo => 'Hinzufügen zu...';

  @override
  String get timeBasedWallpaper => 'Zeitbasiertes Hintergrundbild';

  @override
  String get pickDayWallpaper => 'Tag-Hintergrundbild auswählen';

  @override
  String get pickNightWallpaper => 'Nacht-Hintergrundbild auswählen';

  @override
  String get accessibility => 'Barrierefreiheit';

  @override
  String get defaultLauncherIsDefault =>
      'LTvLauncher ist der Standard-Launcher';

  @override
  String get defaultLauncherNotDefault =>
      'LTvLauncher ist nicht der Standard-Launcher';

  @override
  String get setAsDefaultLauncher => 'Als Standard-Launcher festlegen';

  @override
  String get defaultLauncherDescription =>
      'Wenn als Standard-Launcher festgelegt, kehrt die Home-Taste immer zu LTvLauncher zurück. Der TV bootet ebenfalls direkt in LTvLauncher.';

  @override
  String get inputs => 'Eingänge';

  @override
  String get inputSources => 'Eingabequellen';

  @override
  String get backupAndRestore => 'Sichern & Wiederherstellen';

  @override
  String get exportBackup => 'Sicherung exportieren';

  @override
  String get importBackup => 'Sicherung importieren';

  @override
  String exportSuccess(String path) {
    return 'Sicherung erfolgreich exportiert nach $path';
  }

  @override
  String get importSuccess => 'Sicherung erfolgreich importiert';

  @override
  String get importConfirm =>
      'Möchten Sie die Sicherung wirklich importieren? Dies wird Ihre aktuellen Einstellungen und Ihr Layout überschreiben.';

  @override
  String get noBackupFiles => 'Keine Sicherungsdateien gefunden';

  @override
  String importError(String error) {
    return 'Importieren der Sicherung fehlgeschlagen: $error';
  }

  @override
  String exportError(String error) {
    return 'Exportieren der Sicherung fehlgeschlagen: $error';
  }

  @override
  String get shareBackup => 'Sicherung teilen';

  @override
  String get notificationBell => 'Benachrichtigungsglocke';

  @override
  String get autoHideNotificationBell =>
      'Benachrichtigungsglocke automatisch ausblenden';

  @override
  String get continueWatching => 'Weiterschauen';

  @override
  String get showContinueWatchingOnHome =>
      'Weiterschauen auf dem Startbildschirm anzeigen';

  @override
  String get permissionDeniedContinueWatching =>
      'Berechtigung erforderlich, um Weiterschauen anzuzeigen';

  @override
  String get interface => 'Oberfläche';

  @override
  String get system => 'System';

  @override
  String get accentColor => 'Akzentfarbe';

  @override
  String get miscellaneous => 'Sonstiges';

  @override
  String get screensaverSettings => 'Bildschirmschoner-Einstellungen';

  @override
  String get screensaverClockStyle => 'Bildschirmschoner-Uhrstil';

  @override
  String get screensaverAnimation => 'Bildschirmschoner-Animation';

  @override
  String get screensaverAnimationBounce => 'DVD-Abprall';

  @override
  String get screensaverAnimationBounceSubtitle =>
      'Klassischer DVD-Logo-Abprall mit Farbwechsel an den Rändern';

  @override
  String get screensaverAnimationFade => 'Sanftes Überblenden';

  @override
  String get screensaverAnimationFadeSubtitle =>
      'Sanftes Ein- und Ausblenden an neuen Positionen';

  @override
  String get screensaverAnimationScatter => 'Zeichen-Streuung';

  @override
  String get screensaverAnimationScatterSubtitle =>
      'Verspielte hüpfende Zeichen';

  @override
  String get dataUsagePeriod => 'Datennutzungszeitraum';

  @override
  String get notificationAccess => 'Benachrichtigungszugriff';

  @override
  String get granted => 'Gewährt';

  @override
  String get permissionRequired => 'Berechtigung erforderlich';

  @override
  String get systemWidePopupAlert => 'Systemweite Popup-Warnung';

  @override
  String get overlayPermissionRequired => 'Overlay-Berechtigung erforderlich';

  @override
  String get enabled => 'Aktiviert';

  @override
  String get disabled => 'Deaktiviert';

  @override
  String get showAppNamesBelowIcons => 'App-Namen unter Symbolen anzeigen';

  @override
  String get dataUsage => 'Datennutzung';

  @override
  String get networkIndicator => 'Netzwerkindikator';

  @override
  String get homeButtonFix => 'Home-Taste-Fix (Google TV)';

  @override
  String get startOnBoot => 'Beim Einschalten starten (Google TV / Fire TV)';

  @override
  String get appLanguage => 'Sprache';

  @override
  String get systemDefault => 'Systemstandard';

  @override
  String get english => 'Englisch';

  @override
  String get spanish => 'Spanisch';

  @override
  String get ukrainian => 'Ukrainisch';

  @override
  String get chinese => 'Chinesisch';

  @override
  String get french => 'Französisch';

  @override
  String get german => 'Deutsch';

  @override
  String get japanese => 'Japanisch';

  @override
  String get portuguese => 'Portugiesisch';

  @override
  String get russian => 'Russisch';

  @override
  String get italian => 'Italienisch';

  @override
  String get hindi => 'Hindi';

  @override
  String get korean => 'Koreanisch';

  @override
  String get arabic => 'Arabisch';

  @override
  String get turkish => 'Türkisch';

  @override
  String get slovenian => 'Slowenisch';

  @override
  String get hebrew => 'Hebräisch';

  @override
  String get hidePersistentNotifications =>
      'Dauerhafte Benachrichtigungen ausblenden';

  @override
  String get blockedNotificationApps => 'Blockierte Apps';

  @override
  String get blockAppNotifications => 'Benachrichtigungen blockieren';

  @override
  String get unblockAppNotifications => 'Benachrichtigungen freigeben';

  @override
  String get noBlockedApps => 'Keine blockierten Apps';

  @override
  String get persistentNotification => 'Dauerhaft';

  @override
  String get unblockAll => 'Alle freigeben';

  @override
  String get weather => 'Wetter';

  @override
  String get showWeatherWarnings => 'Wetter- & Regenwarnungen anzeigen';

  @override
  String get temperatureUnit => 'Temperatureinheit';

  @override
  String get celsius => 'Celsius (°C)';

  @override
  String get fahrenheit => 'Fahrenheit (°F)';

  @override
  String get breezyWeatherSetupHint =>
      'Installieren Sie Breezy Weather und aktivieren Sie \'Lokale Datenfreigabe\' / \'Gadgetbridge\' in den Einstellungen, um Wetter und Regenwarnungen anzuzeigen.';

  @override
  String get displayAndScreensaver => 'Display & Bildschirmschoner';

  @override
  String get notifications => 'Benachrichtigungen';

  @override
  String get continueWatchingDescription =>
      'Zuletzt angesehene Filme und Serien von unterstützten Apps auf dem Startbildschirm anzeigen';

  @override
  String get requestPermission => 'Berechtigung anfordern';

  @override
  String get dismiss => 'Verwerfen';

  @override
  String get openApp => 'Öffnen';

  @override
  String get noBlockedAppsDesc =>
      'Alle Apps dürfen derzeit Benachrichtigungen anzeigen';

  @override
  String get notificationsAllowed => 'Benachrichtigungen erlaubt';

  @override
  String get notificationsBlocked => 'Benachrichtigungen blockiert';

  @override
  String get dpadDismissHint => 'Links: Verwerfen • OK: Optionen';

  @override
  String get dpadOptionsHint => 'OK: Optionen';

  @override
  String get autoAddNewApps => 'Neu installierte Apps zum Launcher hinzufügen';

  @override
  String get whatsNew => 'Neuigkeiten';

  @override
  String get supportUs => 'Uns unterstützen';

  @override
  String get gotIt => 'Verstanden';

  @override
  String get chineseTraditional => 'Chinesisch (Traditionell)';

  @override
  String get clockSize => 'Uhrgröße';

  @override
  String get addToFavorites => 'Zu Favoriten hinzufügen';

  @override
  String get removeFromFavorites => 'Aus Favoriten entfernen';

  @override
  String get setCustomBanner => 'Eigenes Banner festlegen';

  @override
  String get clearCustomBanner => 'Eigenes Banner entfernen';

  @override
  String setBannerError(String error) {
    return 'Banner konnte nicht festgelegt werden: $error';
  }

  @override
  String clearBannerError(String error) {
    return 'Banner konnte nicht entfernt werden: $error';
  }

  @override
  String get grantUsagePermission => 'Nutzungszugriff erlauben';

  @override
  String get daily => 'Täglich';

  @override
  String get weekly => 'Wöchentlich';

  @override
  String get monthly => 'Monatlich';

  @override
  String get optionDefault => 'Standard';

  @override
  String get styleMinimal => 'Minimal';

  @override
  String get stylePremium => 'Premium';

  @override
  String get styleGlow => 'Leuchten';

  @override
  String get styleSquircle => 'Superellipse';

  @override
  String get styleClassic => 'Klassisch';

  @override
  String get styleCapsule => 'Kapsel';

  @override
  String get styleBold => 'Fett';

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
  String get clockMinimalDescription => 'Dünne, elegante Schrift';

  @override
  String get clockBoldDescription => 'Dicke, gut sichtbare Schrift';

  @override
  String get clockRetroDescription =>
      'Festbreitenschrift im Retro-Terminal-Stil';

  @override
  String get clockElegantDescription => 'Klassische Serifenschrift';

  @override
  String get clockNeonDescription => 'Hauchdünner, leuchtender Stil';

  @override
  String get clockPixelDescription => 'Fette Festbreitenschrift im Arcade-Stil';

  @override
  String get clockDigitalDescription => 'Klare Festbreitenanzeige';

  @override
  String get clearAll => 'Alle löschen';

  @override
  String get allCaughtUp => 'Alles erledigt!';

  @override
  String get noInputs => 'Keine Eingänge gefunden';

  @override
  String get sectionsReorderHint =>
      'Mit ◄ / ► auswählen, dann mit ▲ / ▼ verschieben';

  @override
  String get noApplicationsFound => 'Keine Anwendungen gefunden';

  @override
  String get lastUsed => 'Zuletzt verwendet';

  @override
  String get customName => 'Eigener Name';

  @override
  String get customOption => 'Eigener...';

  @override
  String homeButtonFixHint(String setting) {
    return 'Wenn du Google TV verwendest, aktiviere „$setting“, damit die Home-Taste diesen Launcher öffnet.';
  }

  @override
  String get selectedAccent => 'Ausgewählter Akzent';

  @override
  String hideAllFrom(String name) {
    return 'Alle von $name ausblenden';
  }

  @override
  String get playResume => 'Abspielen / Fortsetzen';

  @override
  String get cardSize => 'Kartengröße';

  @override
  String get maximumItems => 'Maximale Anzahl';

  @override
  String get hideNearlyFinished => 'Fast beendete ausblenden';

  @override
  String get playbackProgressBar => 'Fortschrittsbalken';

  @override
  String get playbackPercentage => 'Fortschritt in Prozent';

  @override
  String get episodeDetails => 'Episoden- und Videodetails';

  @override
  String get continueWatchingApps => 'Apps mit „Weiterschauen“';

  @override
  String blockedCount(int count) {
    return '$count blockiert';
  }

  @override
  String get manage => 'Verwalten';

  @override
  String get restoreHiddenPrograms =>
      'Ausgeblendete Sendungen wiederherstellen';

  @override
  String hiddenCount(int count) {
    return '$count ausgeblendet';
  }

  @override
  String get hiddenProgramsRestored =>
      'Alle ausgeblendeten Sendungen wiederhergestellt';

  @override
  String get unlimited => 'Unbegrenzt';

  @override
  String itemsCount(int count) {
    return '$count Einträge';
  }

  @override
  String get off => 'Aus';

  @override
  String get watchNextAccess => '„Watch Next“-Zugriff';

  @override
  String maxItemsDescription(int count) {
    return 'Bis zu $count aktuelle Einträge anzeigen';
  }

  @override
  String get unlimitedDescription => 'Alle verfügbaren Einträge anzeigen';

  @override
  String hideThresholdDescription(int percent) {
    return 'Einträge ausblenden, die über $percent% angesehen wurden';
  }

  @override
  String get hideThresholdOffDescription =>
      'Alle Einträge unabhängig vom Fortschritt anzeigen';

  @override
  String get blockedFromContinueWatching => 'Für „Weiterschauen“ blockiert';

  @override
  String get allAppsAllowedDescription =>
      'Alle unterstützten Apps können Einträge in „Weiterschauen“ anzeigen.';

  @override
  String get unblock => 'Freigeben';

  @override
  String get activeAppsDescription =>
      'Apps, die derzeit Einträge für „Weiterschauen“ auf dem Startbildschirm liefern';

  @override
  String get noActiveApps =>
      'Derzeit liefert keine App Einträge für „Weiterschauen“. Sobald unterstützte Apps Einträge hinzufügen, erscheinen sie hier.';

  @override
  String get allInstalledApps => 'Alle installierten Apps';

  @override
  String get allInstalledAppsDescription =>
      'Ausschalten, damit eine App keine Einträge zu „Weiterschauen“ hinzufügt';

  @override
  String get blocked => 'Blockiert';

  @override
  String get allowed => 'Erlaubt';

  @override
  String deleteSectionTitle(String name) {
    return '„$name“ löschen?';
  }

  @override
  String get deleteSectionDescription =>
      'Der Abschnitt wird vom Startbildschirm entfernt. Deine Apps bleiben installiert.';

  @override
  String emptySectionHint(String action) {
    return 'Halte OK auf einer App gedrückt und wähle „$action“, um sie hier hinzuzufügen.';
  }

  @override
  String get colorPurple => 'Lila';

  @override
  String get colorTeal => 'Blaugrün';

  @override
  String get colorBlue => 'Blau';

  @override
  String get colorOrange => 'Orange';

  @override
  String get colorPink => 'Pink';

  @override
  String get colorGreen => 'Grün';

  @override
  String get colorWhite => 'Weiß';

  @override
  String get colorYellow => 'Gelb';

  @override
  String get colorRed => 'Rot';

  @override
  String get colorCyan => 'Cyan';

  @override
  String get colorIndigo => 'Indigo';

  @override
  String get colorLime => 'Limette';

  @override
  String get colorAmber => 'Bernstein';

  @override
  String get colorRose => 'Rosé';

  @override
  String get colorIceBlue => 'Eisblau';
}
