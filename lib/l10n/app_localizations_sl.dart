// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Slovenian (`sl`).
class AppLocalizationsSl extends AppLocalizations {
  AppLocalizationsSl([String locale = 'sl']) : super(locale);

  @override
  String get aboutFlauncher => 'O programu LTvLauncher';

  @override
  String get addCategory => 'Dodaj kategorijo';

  @override
  String get addSection => 'Dodaj razdelek';

  @override
  String get alphabetical => 'Po abecedi';

  @override
  String get appCardHighlightAnimation =>
      'Animacija označevanja kartice aplikacije';

  @override
  String get appInfo => 'Podatki o aplikaciji';

  @override
  String get appKeyClick => 'Zvok klika ob pritisku tipke';

  @override
  String get applications => 'Aplikacije';

  @override
  String get autoHideAppBar => 'Samodejno skrij vrstico stanja';

  @override
  String get backButtonAction => 'Dejanje gumba Nazaj';

  @override
  String get category => 'Kategorija';

  @override
  String get categories => 'Kategorije';

  @override
  String get columnCount => 'Število stolpcev';

  @override
  String get date => 'Datum';

  @override
  String get dateAndTimeFormat => 'Oblika datuma in časa';

  @override
  String get delete => 'Izbriši';

  @override
  String get dialogOptionBackButtonActionDoNothing => 'Ne naredi ničesar';

  @override
  String get dialogOptionBackButtonActionShowScreensaver =>
      'Prikaži ohranjevalnik zaslona';

  @override
  String get dialogOptionBackButtonActionShowClock => 'Prikaži uro';

  @override
  String get dialogTextNoFileExplorer =>
      'Za izbiro slike namestite raziskovalec datotek.';

  @override
  String disambiguateCategoryTitle(String title) {
    return '$title (Kategorija)';
  }

  @override
  String get gradient => 'Prehod';

  @override
  String get favoriteApps => 'Priljubljene aplikacije';

  @override
  String get grid => 'Mreža';

  @override
  String get height => 'Višina';

  @override
  String get hide => 'Skrij';

  @override
  String get hiddenApplications => 'Skrite aplikacije';

  @override
  String get launcherSections => 'Razdelki';

  @override
  String get layout => 'Postavitev';

  @override
  String get loading => 'Nalaganje';

  @override
  String get manual => 'Ročno';

  @override
  String get modifySection => 'Spremeni razdelek';

  @override
  String get mustNotBeEmpty => 'Ne sme biti prazno';

  @override
  String get name => 'Ime';

  @override
  String get newSection => 'Nov razdelek';

  @override
  String get nonTvApplications => 'Ne-TV aplikacije';

  @override
  String get open => 'Odpri';

  @override
  String get picture => 'Slika';

  @override
  String removeFrom(String name) {
    return 'Odstrani iz $name';
  }

  @override
  String get renameCategory => 'Preimenuj kategorijo';

  @override
  String get reorder => 'Preuredi';

  @override
  String get row => 'Vrstica';

  @override
  String get rowHeight => 'Višina vrstice';

  @override
  String get save => 'Shrani';

  @override
  String get spacer => 'Presledek';

  @override
  String get statusBar => 'Vrstica stanja';

  @override
  String get settings => 'Nastavitve';

  @override
  String get show => 'Prikaži';

  @override
  String get showCategoryTitles => 'Prikaži naslove kategorij';

  @override
  String get showCategoryAppCount => 'Prikaži število aplikacij v kategorijah';

  @override
  String get themes => 'Teme';

  @override
  String get hideHighlightOutlineOnHomescreen =>
      'Skrij obrobo poudarka na domačem zaslonu';

  @override
  String get appSelectorTransitionAnimation =>
      'Prehodna animacija izbirnika aplikacij';

  @override
  String get sort => 'Razvrsti';

  @override
  String get systemSettings => 'Sistemske nastavitve';

  @override
  String get textEmptyCategory => 'Ta kategorija je prazna.';

  @override
  String get time => 'Čas';

  @override
  String get tvApplications => 'TV aplikacije';

  @override
  String get type => 'Vrsta';

  @override
  String get uninstall => 'Odmesti';

  @override
  String get wallpaper => 'Ozadje';

  @override
  String get withEllipsisAddTo => 'Dodaj v...';

  @override
  String get timeBasedWallpaper => 'Časovno odvisno ozadje';

  @override
  String get pickDayWallpaper => 'Izberi dnevno ozadje';

  @override
  String get pickNightWallpaper => 'Izberi nočno ozadje';

  @override
  String get accessibility => 'Dostopnost';

  @override
  String get defaultLauncherIsDefault => 'LTvLauncher je privzeti zaganjalnik';

  @override
  String get defaultLauncherNotDefault => 'LTvLauncher ni privzeti zaganjalnik';

  @override
  String get setAsDefaultLauncher => 'Nastavi kot privzeti zaganjalnik';

  @override
  String get defaultLauncherDescription =>
      'Ko je nastavljen kot privzeti zaganjalnik, se s pritiskom na gumb Domov vedno vrnete v LTvLauncher. TV se bo zagnal neposredno v LTvLauncher.';

  @override
  String get inputs => 'Vhodi';

  @override
  String get inputSources => 'Vhodni viri';

  @override
  String get backupAndRestore => 'Varnostno kopiranje in obnovitev';

  @override
  String get exportBackup => 'Izvozi varnostno kopijo';

  @override
  String get importBackup => 'Uvozi varnostno kopijo';

  @override
  String exportSuccess(String path) {
    return 'Varnostna kopija uspešno izvožena v $path';
  }

  @override
  String get importSuccess => 'Varnostna kopija uspešno uvožena';

  @override
  String get importConfirm =>
      'Ali ste prepričani, da želite uvoziti varnostno kopijo? To bo prepisalo vaše trenutne nastavitve in postavitev.';

  @override
  String get noBackupFiles => 'Datotek varnostnih kopij ni bilo mogoče najti';

  @override
  String importError(String error) {
    return 'Uvoz varnostne kopije ni uspel: $error';
  }

  @override
  String exportError(String error) {
    return 'Izvoz varnostne kopije ni uspel: $error';
  }

  @override
  String get shareBackup => 'Deli varnostno kopijo';

  @override
  String get notificationBell => 'Zvonček za obvestila';

  @override
  String get autoHideNotificationBell => 'Samodejno skrij zvonček za obvestila';

  @override
  String get continueWatching => 'Nadaljuj z ogledom';

  @override
  String get showContinueWatchingOnHome =>
      'Prikaži Nadaljuj z ogledom na domačem zaslonu';

  @override
  String get permissionDeniedContinueWatching =>
      'Za prikaz Nadaljuj z ogledom je potrebno dovoljenje';

  @override
  String get interface => 'Vmesnik';

  @override
  String get system => 'Sistem';

  @override
  String get accentColor => 'Poudarjena barva';

  @override
  String get miscellaneous => 'Razno';

  @override
  String get screensaverSettings => 'Nastavitve ohranjevalnika zaslona';

  @override
  String get screensaverClockStyle => 'Slog ure ohranjevalnika zaslona';

  @override
  String get screensaverAnimation => 'Animacija ohranjevalnika zaslona';

  @override
  String get screensaverAnimationBounce => 'DVD odboj';

  @override
  String get screensaverAnimationBounceSubtitle =>
      'Klasičen odboj logotipa s spreminjanjem barv ob stenah';

  @override
  String get screensaverAnimationFade => 'Minimalno bledenje';

  @override
  String get screensaverAnimationFadeSubtitle =>
      'Gladko bledenje in pojavljanje na novih položajih';

  @override
  String get screensaverAnimationScatter => 'Razpršeni znaki';

  @override
  String get screensaverAnimationScatterSubtitle =>
      'Razposajeni poskakujoči znaki';

  @override
  String get dataUsagePeriod => 'Obdobje porabe podatkov';

  @override
  String get notificationAccess => 'Dostop do obvestil';

  @override
  String get granted => 'Odobreno';

  @override
  String get permissionRequired => 'Potrebno dovoljenje';

  @override
  String get systemWidePopupAlert => 'Sistemsko pojavno opozorilo';

  @override
  String get overlayPermissionRequired => 'Potrebno dovoljenje za prekrivanje';

  @override
  String get enabled => 'Omogočeno';

  @override
  String get disabled => 'Onemogočeno';

  @override
  String get showAppNamesBelowIcons => 'Prikaži imena aplikacij pod ikonami';

  @override
  String get dataUsage => 'Poraba podatkov';

  @override
  String get networkIndicator => 'Indikator omrežja';

  @override
  String get homeButtonFix => 'Popravek gumba Domov (Google TV)';

  @override
  String get startOnBoot => 'Zaženi ob zagonu (Google TV / Fire TV)';

  @override
  String get appLanguage => 'Jezik';

  @override
  String get systemDefault => 'Sistemsko privzeto';

  @override
  String get english => 'Angleščina';

  @override
  String get spanish => 'Španščina';

  @override
  String get ukrainian => 'Ukrajinščina';

  @override
  String get chinese => 'Kitajščina';

  @override
  String get french => 'Francoščina';

  @override
  String get german => 'Nemščina';

  @override
  String get japanese => 'Japonščina';

  @override
  String get portuguese => 'Portugalščina';

  @override
  String get russian => 'Ruščina';

  @override
  String get italian => 'Italijanščina';

  @override
  String get hindi => 'Hindijščina';

  @override
  String get korean => 'Korejščina';

  @override
  String get arabic => 'Arabščina';

  @override
  String get turkish => 'Turščina';

  @override
  String get slovenian => 'Slovenščina';

  @override
  String get hebrew => 'Hebrejščina';

  @override
  String get hidePersistentNotifications => 'Skrij trajna obvestila';

  @override
  String get blockedNotificationApps => 'Blokirane aplikacije';

  @override
  String get blockAppNotifications => 'Blokiraj obvestila';

  @override
  String get unblockAppNotifications => 'Odblokiraj obvestila';

  @override
  String get noBlockedApps => 'Ni blokiranih aplikacij';

  @override
  String get persistentNotification => 'Trajno';

  @override
  String get unblockAll => 'Odblokiraj vse';

  @override
  String get weather => 'Vreme';

  @override
  String get showWeatherWarnings => 'Prikaži vremenska in dežna opozorila';

  @override
  String get temperatureUnit => 'Enota za temperaturo';

  @override
  String get celsius => 'Celzij (°C)';

  @override
  String get fahrenheit => 'Fahrenheit (°F)';

  @override
  String get breezyWeatherSetupHint =>
      'Namestite Breezy Weather in v njegovih nastavitvah omogočite »Lokalna skupna raba podatkov« / »Gadgetbridge«, da boste videli opozorila za vreme in dež.';

  @override
  String get displayAndScreensaver => 'Zaslon in ohranjevalnik';

  @override
  String get notifications => 'Obvestila';

  @override
  String get continueWatchingDescription =>
      'Prikaži nedavno gledane filme in TV-oddaje iz podprtih aplikacij na domačem zaslonu';

  @override
  String get requestPermission => 'Zahtevaj dovoljenje';

  @override
  String get dismiss => 'Opusti';

  @override
  String get openApp => 'Odpri';

  @override
  String get noBlockedAppsDesc =>
      'Vsem aplikacijam je trenutno dovoljeno prikazovanje obvestil';

  @override
  String get notificationsAllowed => 'Obvestila dovoljena';

  @override
  String get notificationsBlocked => 'Obvestila blokirana';

  @override
  String get dpadDismissHint => 'Levo: Opusti • OK: Možnosti';

  @override
  String get dpadOptionsHint => 'OK: Možnosti';

  @override
  String get autoAddNewApps =>
      'Dodaj na novo nameščene aplikacije v zaganjalnik';

  @override
  String get whatsNew => 'Novosti';

  @override
  String get supportUs => 'Podprite nas';

  @override
  String get gotIt => 'Razumem';

  @override
  String get chineseTraditional => 'Kitajščina (tradicionalna)';

  @override
  String get clockSize => 'Velikost ure';

  @override
  String get addToFavorites => 'Dodaj med priljubljene';

  @override
  String get removeFromFavorites => 'Odstrani iz priljubljenih';

  @override
  String get setCustomBanner => 'Nastavi pasico po meri';

  @override
  String get clearCustomBanner => 'Odstrani pasico po meri';

  @override
  String setBannerError(String error) {
    return 'Pasice ni bilo mogoče nastaviti: $error';
  }

  @override
  String clearBannerError(String error) {
    return 'Pasice ni bilo mogoče odstraniti: $error';
  }

  @override
  String get grantUsagePermission => 'Dovoli dostop do uporabe';

  @override
  String get daily => 'Dnevno';

  @override
  String get weekly => 'Tedensko';

  @override
  String get monthly => 'Mesečno';

  @override
  String get optionDefault => 'Privzeto';

  @override
  String get styleMinimal => 'Minimalno';

  @override
  String get stylePremium => 'Premium';

  @override
  String get styleGlow => 'Sij';

  @override
  String get styleSquircle => 'Superelipsa';

  @override
  String get styleClassic => 'Klasično';

  @override
  String get styleCapsule => 'Kapsula';

  @override
  String get styleBold => 'Krepko';

  @override
  String get styleRetro => 'Retro';

  @override
  String get styleElegant => 'Elegantno';

  @override
  String get styleNeon => 'Neon';

  @override
  String get stylePixel => 'Piksel';

  @override
  String get styleDigital => 'Digitalno';

  @override
  String get clockMinimalDescription => 'Tanka, elegantna pisava';

  @override
  String get clockBoldDescription => 'Debela, dobro vidna pisava';

  @override
  String get clockRetroDescription => 'Enakomerna širina, slog retro terminala';

  @override
  String get clockElegantDescription => 'Klasična pisava s serifi';

  @override
  String get clockNeonDescription => 'Izjemno tanek, žareč slog';

  @override
  String get clockPixelDescription => 'Krepka enakomerna širina, arkadni slog';

  @override
  String get clockDigitalDescription => 'Čist prikaz z enakomerno širino';

  @override
  String get clearAll => 'Počisti vse';

  @override
  String get allCaughtUp => 'Ni novih obvestil!';

  @override
  String get noInputs => 'Ni zaznanih vhodov';

  @override
  String get sectionsReorderHint => 'Izberite z ◄ / ►, nato premikajte z ▲ / ▼';

  @override
  String get noApplicationsFound => 'Ni najdenih aplikacij';

  @override
  String get lastUsed => 'Zadnja uporaba';

  @override
  String get customName => 'Ime po meri';

  @override
  String get customOption => 'Po meri...';

  @override
  String homeButtonFixHint(String setting) {
    return 'Če uporabljate Google TV, vklopite »$setting«, da bo gumb Domov odprl ta zaganjalnik.';
  }

  @override
  String get selectedAccent => 'Izbrana barva';

  @override
  String hideAllFrom(String name) {
    return 'Skrij vse iz $name';
  }

  @override
  String get playResume => 'Predvajaj / Nadaljuj';

  @override
  String get cardSize => 'Velikost kartic';

  @override
  String get maximumItems => 'Največ elementov';

  @override
  String get hideNearlyFinished => 'Skrij skoraj ogledano';

  @override
  String get playbackProgressBar => 'Vrstica napredka';

  @override
  String get playbackPercentage => 'Odstotek predvajanja';

  @override
  String get episodeDetails => 'Podrobnosti epizode in videa';

  @override
  String get continueWatchingApps => 'Aplikacije v »Nadaljuj z ogledom«';

  @override
  String blockedCount(int count) {
    return 'Blokirano: $count';
  }

  @override
  String get manage => 'Upravljaj';

  @override
  String get restoreHiddenPrograms => 'Obnovi skrite programe';

  @override
  String hiddenCount(int count) {
    return 'Skrito: $count';
  }

  @override
  String get hiddenProgramsRestored => 'Vsi skriti programi so obnovljeni';

  @override
  String get unlimited => 'Neomejeno';

  @override
  String itemsCount(int count) {
    return 'Elementov: $count';
  }

  @override
  String get off => 'Izklopljeno';

  @override
  String get watchNextAccess => 'Dostop do Watch Next';

  @override
  String maxItemsDescription(int count) {
    return 'Prikaži nedavne elemente, največ: $count';
  }

  @override
  String get unlimitedDescription => 'Prikaži vse razpoložljive elemente';

  @override
  String hideThresholdDescription(int percent) {
    return 'Skrij elemente, ogledane več kot $percent%';
  }

  @override
  String get hideThresholdOffDescription =>
      'Prikaži vse elemente ne glede na napredek';

  @override
  String get blockedFromContinueWatching => 'Blokirano v »Nadaljuj z ogledom«';

  @override
  String get allAppsAllowedDescription =>
      'Vse podprte aplikacije lahko prikazujejo elemente v »Nadaljuj z ogledom«.';

  @override
  String get unblock => 'Odblokiraj';

  @override
  String get activeAppsDescription =>
      'Aplikacije, ki trenutno dodajajo elemente v »Nadaljuj z ogledom« na začetnem zaslonu';

  @override
  String get noActiveApps =>
      'Trenutno nobena aplikacija ne dodaja elementov v »Nadaljuj z ogledom«. Ko jih podprte aplikacije dodajo, se prikažejo tukaj.';

  @override
  String get allInstalledApps => 'Vse nameščene aplikacije';

  @override
  String get allInstalledAppsDescription =>
      'Izklopite aplikacijo, da ne bo dodajala elementov v »Nadaljuj z ogledom«';

  @override
  String get blocked => 'Blokirano';

  @override
  String get allowed => 'Dovoljeno';

  @override
  String deleteSectionTitle(String name) {
    return 'Izbrišem »$name«?';
  }

  @override
  String get deleteSectionDescription =>
      'Razdelek bo odstranjen z začetnega zaslona. Aplikacije ostanejo nameščene.';

  @override
  String emptySectionHint(String action) {
    return 'Pridržite OK na aplikaciji in izberite »$action«, da jo dodate sem.';
  }

  @override
  String get colorPurple => 'Vijolična';

  @override
  String get colorTeal => 'Modrozelena';

  @override
  String get colorBlue => 'Modra';

  @override
  String get colorOrange => 'Oranžna';

  @override
  String get colorPink => 'Rožnata';

  @override
  String get colorGreen => 'Zelena';

  @override
  String get colorWhite => 'Bela';

  @override
  String get colorYellow => 'Rumena';

  @override
  String get colorRed => 'Rdeča';

  @override
  String get colorCyan => 'Cian';

  @override
  String get colorIndigo => 'Indigo';

  @override
  String get colorLime => 'Limeta';

  @override
  String get colorAmber => 'Jantarna';

  @override
  String get colorRose => 'Rožnato rdeča';

  @override
  String get colorIceBlue => 'Ledeno modra';
}
