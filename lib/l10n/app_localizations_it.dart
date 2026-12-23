// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get aboutFlauncher => 'Informazioni su LTvLauncher';

  @override
  String get addCategory => 'Aggiungi categoria';

  @override
  String get addSection => 'Aggiungi sezione';

  @override
  String get alphabetical => 'Alfabetico';

  @override
  String get appCardHighlightAnimation =>
      'Animazione evidenziazione scheda app';

  @override
  String get appInfo => 'Info app';

  @override
  String get appKeyClick => 'Suono clic alla pressione del tasto';

  @override
  String get applications => 'Applicazioni';

  @override
  String get autoHideAppBar => 'Nascondi automaticamente barra di stato';

  @override
  String get backButtonAction => 'Azione pulsante Indietro';

  @override
  String get category => 'Categoria';

  @override
  String get categories => 'Categorie';

  @override
  String get columnCount => 'Numero di colonne';

  @override
  String get date => 'Data';

  @override
  String get dateAndTimeFormat => 'Formato data e ora';

  @override
  String get delete => 'Elimina';

  @override
  String get dialogOptionBackButtonActionDoNothing => 'Non fare nulla';

  @override
  String get dialogOptionBackButtonActionShowScreensaver =>
      'Mostra salvaschermo';

  @override
  String get dialogOptionBackButtonActionShowClock => 'Mostra orologio';

  @override
  String get dialogTextNoFileExplorer =>
      'Installa un file manager per selezionare un\'immagine.';

  @override
  String disambiguateCategoryTitle(String title) {
    return '$title (Categoria)';
  }

  @override
  String get gradient => 'Sfumatura';

  @override
  String get favoriteApps => 'App preferite';

  @override
  String get grid => 'Griglia';

  @override
  String get height => 'Altezza';

  @override
  String get hide => 'Nascondi';

  @override
  String get hiddenApplications => 'App nascoste';

  @override
  String get launcherSections => 'Sezioni';

  @override
  String get layout => 'Layout';

  @override
  String get loading => 'Caricamento';

  @override
  String get manual => 'Manuale';

  @override
  String get modifySection => 'Modifica sezione';

  @override
  String get mustNotBeEmpty => 'Non può essere vuoto';

  @override
  String get name => 'Nome';

  @override
  String get newSection => 'Nuova sezione';

  @override
  String get nonTvApplications => 'App non TV';

  @override
  String get open => 'Apri';

  @override
  String get picture => 'Immagine';

  @override
  String removeFrom(String name) {
    return 'Rimuovi da $name';
  }

  @override
  String get renameCategory => 'Rinomina categoria';

  @override
  String get reorder => 'Riordina';

  @override
  String get row => 'Riga';

  @override
  String get rowHeight => 'Altezza riga';

  @override
  String get save => 'Salva';

  @override
  String get spacer => 'Spaziatore';

  @override
  String get statusBar => 'Barra di stato';

  @override
  String get settings => 'Impostazioni';

  @override
  String get show => 'Mostra';

  @override
  String get showCategoryTitles => 'Mostra titoli delle categorie';

  @override
  String get showCategoryAppCount => 'Mostra numero di app nelle categorie';

  @override
  String get themes => 'Temi';

  @override
  String get hideHighlightOutlineOnHomescreen =>
      'Nascondi contorno evidenziazione nella schermata Home';

  @override
  String get appSelectorTransitionAnimation =>
      'Animazione transizione selettore app';

  @override
  String get sort => 'Ordina';

  @override
  String get systemSettings => 'Impostazioni di sistema';

  @override
  String get textEmptyCategory => 'Questa categoria è vuota.';

  @override
  String get time => 'Ora';

  @override
  String get tvApplications => 'App TV';

  @override
  String get type => 'Tipo';

  @override
  String get uninstall => 'Disinstalla';

  @override
  String get wallpaper => 'Sfondo';

  @override
  String get withEllipsisAddTo => 'Aggiungi a...';

  @override
  String get timeBasedWallpaper => 'Sfondo basato sull\'ora';

  @override
  String get pickDayWallpaper => 'Scegli sfondo diurno';

  @override
  String get pickNightWallpaper => 'Scegli sfondo notturno';

  @override
  String get accessibility => 'Accessibilità';

  @override
  String get defaultLauncherIsDefault =>
      'LTvLauncher è il launcher predefinito';

  @override
  String get defaultLauncherNotDefault =>
      'LTvLauncher non è il launcher predefinito';

  @override
  String get setAsDefaultLauncher => 'Imposta come launcher predefinito';

  @override
  String get defaultLauncherDescription =>
      'Quando impostato come launcher predefinito, il pulsante Home tornerà sempre a LTvLauncher. La TV si avvierà direttamente su LTvLauncher.';

  @override
  String get inputs => 'Ingressi';

  @override
  String get inputSources => 'Sorgenti di ingresso';

  @override
  String get backupAndRestore => 'Backup e Ripristino';

  @override
  String get exportBackup => 'Esporta Backup';

  @override
  String get importBackup => 'Importa Backup';

  @override
  String exportSuccess(String path) {
    return 'Backup esportato con successo in $path';
  }

  @override
  String get importSuccess => 'Backup importato con successo';

  @override
  String get importConfirm =>
      'Sei sicuro di voler importare il backup? Questo sovrascriverà le tue impostazioni e il layout attuali.';

  @override
  String get noBackupFiles => 'Nessun file di backup trovato';

  @override
  String importError(String error) {
    return 'Impossibile importare il backup: $error';
  }

  @override
  String exportError(String error) {
    return 'Impossibile esportare il backup: $error';
  }

  @override
  String get shareBackup => 'Condividi Backup';

  @override
  String get notificationBell => 'Campanella notifiche';

  @override
  String get autoHideNotificationBell =>
      'Nascondi automaticamente campanella notifiche';

  @override
  String get continueWatching => 'Continua a guardare';

  @override
  String get showContinueWatchingOnHome =>
      'Mostra Continua a guardare nella Home';

  @override
  String get permissionDeniedContinueWatching =>
      'Autorizzazione richiesta per mostrare Continua a guardare';

  @override
  String get interface => 'Interfaccia';

  @override
  String get system => 'Sistema';

  @override
  String get accentColor => 'Colore primario';

  @override
  String get miscellaneous => 'Varie';

  @override
  String get screensaverSettings => 'Impostazioni salvaschermo';

  @override
  String get screensaverClockStyle => 'Stile orologio salvaschermo';

  @override
  String get screensaverAnimation => 'Animazione salvaschermo';

  @override
  String get screensaverAnimationBounce => 'Rimbalzo DVD';

  @override
  String get screensaverAnimationBounceSubtitle =>
      'Classico rimbalzo logo DVD con cambio colore sui bordi';

  @override
  String get screensaverAnimationFade => 'Dissolvenza minimale';

  @override
  String get screensaverAnimationFadeSubtitle =>
      'Dissolvenza fluida in nuove posizioni';

  @override
  String get screensaverAnimationScatter => 'Dispersione caratteri';

  @override
  String get screensaverAnimationScatterSubtitle =>
      'Simpatici caratteri che rimbalzano';

  @override
  String get dataUsagePeriod => 'Periodo utilizzo dati';

  @override
  String get notificationAccess => 'Accesso notifiche';

  @override
  String get granted => 'Concesso';

  @override
  String get permissionRequired => 'Autorizzazione richiesta';

  @override
  String get systemWidePopupAlert => 'Avviso popup di sistema';

  @override
  String get overlayPermissionRequired =>
      'Autorizzazione sovrapposizione richiesta';

  @override
  String get enabled => 'Abilitato';

  @override
  String get disabled => 'Disabilitato';

  @override
  String get showAppNamesBelowIcons => 'Mostra nomi app sotto le icone';

  @override
  String get dataUsage => 'Utilizzo dati';

  @override
  String get networkIndicator => 'Indicatore di rete';

  @override
  String get homeButtonFix => 'Fix pulsante Home (Google TV)';

  @override
  String get startOnBoot => 'Avvia all\'accensione (Google TV / Fire TV)';

  @override
  String get appLanguage => 'Lingua';

  @override
  String get systemDefault => 'Predefinito di sistema';

  @override
  String get english => 'Inglese';

  @override
  String get spanish => 'Spagnolo';

  @override
  String get ukrainian => 'Ucraino';

  @override
  String get chinese => 'Cinese';

  @override
  String get french => 'Francese';

  @override
  String get german => 'Tedesco';

  @override
  String get japanese => 'Giapponese';

  @override
  String get portuguese => 'Portoghese';

  @override
  String get russian => 'Russo';

  @override
  String get italian => 'Italiano';

  @override
  String get hindi => 'Hindi';

  @override
  String get korean => 'Coreano';

  @override
  String get arabic => 'Arabo';

  @override
  String get turkish => 'Turco';

  @override
  String get slovenian => 'Sloveno';

  @override
  String get hebrew => 'Ebraico';

  @override
  String get hidePersistentNotifications => 'Nascondi notifiche persistenti';

  @override
  String get blockedNotificationApps => 'App bloccate';

  @override
  String get blockAppNotifications => 'Blocca notifiche';

  @override
  String get unblockAppNotifications => 'Sblocca notifiche';

  @override
  String get noBlockedApps => 'Nessuna app bloccata';

  @override
  String get persistentNotification => 'Persistente';

  @override
  String get unblockAll => 'Sblocca tutto';

  @override
  String get weather => 'Meteo';

  @override
  String get showWeatherWarnings => 'Mostra avvisi meteo e pioggia';

  @override
  String get temperatureUnit => 'Unità di temperatura';

  @override
  String get celsius => 'Celsius (°C)';

  @override
  String get fahrenheit => 'Fahrenheit (°F)';

  @override
  String get breezyWeatherSetupHint =>
      'Installa Breezy Weather e abilita \'Condivisione dati locali\' / \'Gadgetbridge\' nelle impostazioni per visualizzare meteo e avvisi di pioggia.';

  @override
  String get displayAndScreensaver => 'Schermo e salvaschermo';

  @override
  String get notifications => 'Notifiche';

  @override
  String get continueWatchingDescription =>
      'Mostra film e programmi TV visti di recente sulla schermata iniziale';

  @override
  String get requestPermission => 'Richiedi autorizzazione';

  @override
  String get dismiss => 'Ignora';

  @override
  String get openApp => 'Apri';

  @override
  String get noBlockedAppsDesc =>
      'Tutte le applicazioni possono attualmente mostrare notifiche';

  @override
  String get notificationsAllowed => 'Notifiche consentite';

  @override
  String get notificationsBlocked => 'Notifiche bloccate';

  @override
  String get dpadDismissHint => 'Sinistra: Ignora • OK: Opzioni';

  @override
  String get dpadOptionsHint => 'OK: Opzioni';

  @override
  String get autoAddNewApps => 'Aggiungi le nuove app installate al launcher';

  @override
  String get whatsNew => 'Novità';

  @override
  String get supportUs => 'Sostienici';

  @override
  String get gotIt => 'Ho capito';

  @override
  String get chineseTraditional => 'Cinese (tradizionale)';

  @override
  String get clockSize => 'Dimensione orologio';

  @override
  String get addToFavorites => 'Aggiungi ai Preferiti';

  @override
  String get removeFromFavorites => 'Rimuovi dai Preferiti';

  @override
  String get setCustomBanner => 'Imposta banner personalizzato';

  @override
  String get clearCustomBanner => 'Rimuovi banner personalizzato';

  @override
  String setBannerError(String error) {
    return 'Impossibile impostare il banner: $error';
  }

  @override
  String clearBannerError(String error) {
    return 'Impossibile rimuovere il banner: $error';
  }

  @override
  String get grantUsagePermission => 'Concedi accesso all\'utilizzo';

  @override
  String get daily => 'Giornaliero';

  @override
  String get weekly => 'Settimanale';

  @override
  String get monthly => 'Mensile';

  @override
  String get optionDefault => 'Predefinito';

  @override
  String get styleMinimal => 'Minimale';

  @override
  String get stylePremium => 'Premium';

  @override
  String get styleGlow => 'Bagliore';

  @override
  String get styleSquircle => 'Supercerchio';

  @override
  String get styleClassic => 'Classico';

  @override
  String get styleCapsule => 'Capsula';

  @override
  String get styleBold => 'Grassetto';

  @override
  String get styleRetro => 'Retrò';

  @override
  String get styleElegant => 'Elegante';

  @override
  String get styleNeon => 'Neon';

  @override
  String get stylePixel => 'Pixel';

  @override
  String get styleDigital => 'Digitale';

  @override
  String get clockMinimalDescription => 'Carattere sottile ed elegante';

  @override
  String get clockBoldDescription => 'Carattere spesso e ben visibile';

  @override
  String get clockRetroDescription => 'Monospazio, stile terminale retrò';

  @override
  String get clockElegantDescription => 'Carattere classico con grazie';

  @override
  String get clockNeonDescription => 'Stile ultrasottile e luminoso';

  @override
  String get clockPixelDescription => 'Monospazio in grassetto, stile arcade';

  @override
  String get clockDigitalDescription => 'Display monospazio pulito';

  @override
  String get clearAll => 'Cancella tutto';

  @override
  String get allCaughtUp => 'Tutto letto!';

  @override
  String get noInputs => 'Nessun ingresso rilevato';

  @override
  String get sectionsReorderHint =>
      'Seleziona con ◄ / ►, poi usa ▲ / ▼ per riordinare';

  @override
  String get noApplicationsFound => 'Nessuna applicazione trovata';

  @override
  String get lastUsed => 'Ultimo utilizzo';

  @override
  String get customName => 'Nome personalizzato';

  @override
  String get customOption => 'Personalizzato...';

  @override
  String homeButtonFixHint(String setting) {
    return 'Se usi Google TV, attiva \"$setting\" per far aprire questo launcher con il pulsante Home.';
  }

  @override
  String get selectedAccent => 'Colore selezionato';

  @override
  String hideAllFrom(String name) {
    return 'Nascondi tutto da $name';
  }

  @override
  String get playResume => 'Riproduci / Riprendi';

  @override
  String get cardSize => 'Dimensione schede';

  @override
  String get maximumItems => 'Numero massimo';

  @override
  String get hideNearlyFinished => 'Nascondi quasi terminati';

  @override
  String get playbackProgressBar => 'Barra di avanzamento';

  @override
  String get playbackPercentage => 'Percentuale di riproduzione';

  @override
  String get episodeDetails => 'Dettagli episodio e video';

  @override
  String get continueWatchingApps => 'App con Continua a guardare';

  @override
  String blockedCount(int count) {
    return '$count bloccate';
  }

  @override
  String get manage => 'Gestisci';

  @override
  String get restoreHiddenPrograms => 'Ripristina programmi nascosti';

  @override
  String hiddenCount(int count) {
    return '$count nascosti';
  }

  @override
  String get hiddenProgramsRestored =>
      'Tutti i programmi nascosti sono stati ripristinati';

  @override
  String get unlimited => 'Illimitato';

  @override
  String itemsCount(int count) {
    return '$count elementi';
  }

  @override
  String get off => 'Disattivato';

  @override
  String get watchNextAccess => 'Accesso a Watch Next';

  @override
  String maxItemsDescription(int count) {
    return 'Mostra fino a $count elementi recenti';
  }

  @override
  String get unlimitedDescription => 'Mostra tutti gli elementi disponibili';

  @override
  String hideThresholdDescription(int percent) {
    return 'Nascondi elementi visti oltre il $percent%';
  }

  @override
  String get hideThresholdOffDescription =>
      'Mostra tutti gli elementi a prescindere dall\'avanzamento';

  @override
  String get blockedFromContinueWatching => 'Bloccata in Continua a guardare';

  @override
  String get allAppsAllowedDescription =>
      'Tutte le app supportate possono mostrare elementi in Continua a guardare.';

  @override
  String get unblock => 'Sblocca';

  @override
  String get activeAppsDescription =>
      'App che al momento forniscono elementi a Continua a guardare nella schermata Home';

  @override
  String get noActiveApps =>
      'Al momento nessuna app fornisce elementi a Continua a guardare. Quando le app supportate ne aggiungeranno, appariranno qui.';

  @override
  String get allInstalledApps => 'Tutte le app installate';

  @override
  String get allInstalledAppsDescription =>
      'Disattiva un\'app per impedirle di aggiungere elementi a Continua a guardare';

  @override
  String get blocked => 'Bloccata';

  @override
  String get allowed => 'Consentita';

  @override
  String deleteSectionTitle(String name) {
    return 'Eliminare \"$name\"?';
  }

  @override
  String get deleteSectionDescription =>
      'La sezione viene rimossa dalla schermata Home. Le tue app restano installate.';

  @override
  String emptySectionHint(String action) {
    return 'Tieni premuto OK su un\'app e scegli \"$action\" per aggiungerla qui.';
  }

  @override
  String get colorPurple => 'Viola';

  @override
  String get colorTeal => 'Verde acqua';

  @override
  String get colorBlue => 'Blu';

  @override
  String get colorOrange => 'Arancione';

  @override
  String get colorPink => 'Rosa';

  @override
  String get colorGreen => 'Verde';

  @override
  String get colorWhite => 'Bianco';

  @override
  String get colorYellow => 'Giallo';

  @override
  String get colorRed => 'Rosso';

  @override
  String get colorCyan => 'Ciano';

  @override
  String get colorIndigo => 'Indaco';

  @override
  String get colorLime => 'Lime';

  @override
  String get colorAmber => 'Ambra';

  @override
  String get colorRose => 'Rosa intenso';

  @override
  String get colorIceBlue => 'Azzurro ghiaccio';
}
