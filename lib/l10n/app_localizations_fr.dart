// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get aboutFlauncher => 'À propos de LTvLauncher';

  @override
  String get addCategory => 'Ajouter une catégorie';

  @override
  String get addSection => 'Ajouter une section';

  @override
  String get alphabetical => 'Alphabétique';

  @override
  String get appCardHighlightAnimation =>
      'Animation de surbrillance de la carte d\'application';

  @override
  String get appInfo => 'Infos sur l\'application';

  @override
  String get appKeyClick => 'Son de clic lors de l\'appui sur une touche';

  @override
  String get applications => 'Applications';

  @override
  String get autoHideAppBar => 'Masquer automatiquement la barre d\'état';

  @override
  String get backButtonAction => 'Action du bouton retour';

  @override
  String get category => 'Catégorie';

  @override
  String get categories => 'Catégories';

  @override
  String get columnCount => 'Nombre de colonnes';

  @override
  String get date => 'Date';

  @override
  String get dateAndTimeFormat => 'Format de la date et de l\'heure';

  @override
  String get delete => 'Supprimer';

  @override
  String get dialogOptionBackButtonActionDoNothing => 'Ne rien faire';

  @override
  String get dialogOptionBackButtonActionShowScreensaver =>
      'Afficher l\'écran de veille';

  @override
  String get dialogOptionBackButtonActionShowClock => 'Afficher l\'horloge';

  @override
  String get dialogTextNoFileExplorer =>
      'Veuillez installer un explorateur de fichiers pour sélectionner une image.';

  @override
  String disambiguateCategoryTitle(String title) {
    return '$title (Catégorie)';
  }

  @override
  String get gradient => 'Dégradé';

  @override
  String get favoriteApps => 'Applications favorites';

  @override
  String get grid => 'Grille';

  @override
  String get height => 'Hauteur';

  @override
  String get hide => 'Masquer';

  @override
  String get hiddenApplications => 'Applications masquées';

  @override
  String get launcherSections => 'Sections';

  @override
  String get layout => 'Disposition';

  @override
  String get loading => 'Chargement';

  @override
  String get manual => 'Manuel';

  @override
  String get modifySection => 'Modifier la section';

  @override
  String get mustNotBeEmpty => 'Ne doit pas être vide';

  @override
  String get name => 'Nom';

  @override
  String get newSection => 'Nouvelle section';

  @override
  String get nonTvApplications => 'Applications non TV';

  @override
  String get open => 'Ouvrir';

  @override
  String get picture => 'Image';

  @override
  String removeFrom(String name) {
    return 'Retirer de $name';
  }

  @override
  String get renameCategory => 'Renommer la catégorie';

  @override
  String get reorder => 'Réorganiser';

  @override
  String get row => 'Ligne';

  @override
  String get rowHeight => 'Hauteur de ligne';

  @override
  String get save => 'Enregistrer';

  @override
  String get spacer => 'Espace';

  @override
  String get statusBar => 'Barre d\'état';

  @override
  String get settings => 'Paramètres';

  @override
  String get show => 'Afficher';

  @override
  String get showCategoryTitles => 'Afficher les titres des catégories';

  @override
  String get showCategoryAppCount =>
      'Afficher le nombre d\'applications dans les catégories';

  @override
  String get themes => 'Thèmes';

  @override
  String get hideHighlightOutlineOnHomescreen =>
      'Masquer le contour de surbrillance sur l\'écran d\'accueil';

  @override
  String get appSelectorTransitionAnimation =>
      'Animation de transition du sélecteur d\'application';

  @override
  String get sort => 'Trier';

  @override
  String get systemSettings => 'Paramètres système';

  @override
  String get textEmptyCategory => 'Cette catégorie est vide.';

  @override
  String get time => 'Heure';

  @override
  String get tvApplications => 'Applications TV';

  @override
  String get type => 'Type';

  @override
  String get uninstall => 'Désinstaller';

  @override
  String get wallpaper => 'Fond d\'écran';

  @override
  String get withEllipsisAddTo => 'Ajouter à...';

  @override
  String get timeBasedWallpaper => 'Fond d\'écran basé sur l\'heure';

  @override
  String get pickDayWallpaper => 'Choisir le fond d\'écran de jour';

  @override
  String get pickNightWallpaper => 'Choisir le fond d\'écran de nuit';

  @override
  String get accessibility => 'Accessibilité';

  @override
  String get defaultLauncherIsDefault =>
      'LTvLauncher est le lanceur par défaut';

  @override
  String get defaultLauncherNotDefault =>
      'LTvLauncher n\'est pas le lanceur par défaut';

  @override
  String get setAsDefaultLauncher => 'Définir comme lanceur par défaut';

  @override
  String get defaultLauncherDescription =>
      'Lorsqu\'il est défini comme lanceur par défaut, le bouton Accueil reviendra toujours à LTvLauncher. La TV démarrera également directement sur LTvLauncher.';

  @override
  String get inputs => 'Entrées';

  @override
  String get inputSources => 'Sources d\'entrée';

  @override
  String get backupAndRestore => 'Sauvegarde et restauration';

  @override
  String get exportBackup => 'Exporter la sauvegarde';

  @override
  String get importBackup => 'Importer la sauvegarde';

  @override
  String exportSuccess(String path) {
    return 'Sauvegarde exportée avec succès vers $path';
  }

  @override
  String get importSuccess => 'Sauvegarde importée avec succès';

  @override
  String get importConfirm =>
      'Voulez-vous vraiment importer la sauvegarde ? Cela remplacera vos paramètres et votre disposition actuels.';

  @override
  String get noBackupFiles => 'Aucun fichier de sauvegarde trouvé';

  @override
  String importError(String error) {
    return 'Échec de l\'importation de la sauvegarde : $error';
  }

  @override
  String exportError(String error) {
    return 'Échec de l\'exportation de la sauvegarde : $error';
  }

  @override
  String get shareBackup => 'Partager la sauvegarde';

  @override
  String get notificationBell => 'Cloche de notification';

  @override
  String get autoHideNotificationBell =>
      'Masquer automatiquement la cloche de notification';

  @override
  String get continueWatching => 'Continuer à regarder';

  @override
  String get showContinueWatchingOnHome =>
      'Afficher Continuer à regarder sur l\'accueil';

  @override
  String get permissionDeniedContinueWatching =>
      'Autorisation requise pour afficher Continuer à regarder';

  @override
  String get interface => 'Interface';

  @override
  String get system => 'Système';

  @override
  String get accentColor => 'Couleur d\'accentuation';

  @override
  String get miscellaneous => 'Divers';

  @override
  String get screensaverSettings => 'Paramètres de l\'écran de veille';

  @override
  String get screensaverClockStyle => 'Style d\'horloge de l\'écran de veille';

  @override
  String get screensaverAnimation => 'Animation de l\'économiseur d\'écran';

  @override
  String get screensaverAnimationBounce => 'Rebond DVD';

  @override
  String get screensaverAnimationBounceSubtitle =>
      'Rebond classique style logo DVD avec changement de couleur';

  @override
  String get screensaverAnimationFade => 'Fondu minimal';

  @override
  String get screensaverAnimationFadeSubtitle =>
      'Fondu fluide entrant et sortant à de nouvelles positions';

  @override
  String get screensaverAnimationScatter => 'Dispersion de caractères';

  @override
  String get screensaverAnimationScatterSubtitle =>
      'Caractères bondissants amusants';

  @override
  String get dataUsagePeriod => 'Période d\'utilisation des données';

  @override
  String get notificationAccess => 'Accès aux notifications';

  @override
  String get granted => 'Accordé';

  @override
  String get permissionRequired => 'Autorisation requise';

  @override
  String get systemWidePopupAlert =>
      'Alerte contextuelle à l\'échelle du système';

  @override
  String get overlayPermissionRequired =>
      'Autorisation de superposition requise';

  @override
  String get enabled => 'Activé';

  @override
  String get disabled => 'Désactivé';

  @override
  String get showAppNamesBelowIcons =>
      'Afficher les noms des applications sous les icônes';

  @override
  String get dataUsage => 'Utilisation des données';

  @override
  String get networkIndicator => 'Indicateur réseau';

  @override
  String get homeButtonFix => 'Correction du bouton Accueil (Google TV)';

  @override
  String get startOnBoot => 'Lancer au démarrage (Google TV / Fire TV)';

  @override
  String get appLanguage => 'Langue';

  @override
  String get systemDefault => 'Système par défaut';

  @override
  String get english => 'Anglais';

  @override
  String get spanish => 'Espagnol';

  @override
  String get ukrainian => 'Ukrainien';

  @override
  String get chinese => 'Chinois';

  @override
  String get french => 'Français';

  @override
  String get german => 'Allemand';

  @override
  String get japanese => 'Japonais';

  @override
  String get portuguese => 'Portugais';

  @override
  String get russian => 'Russe';

  @override
  String get italian => 'Italien';

  @override
  String get hindi => 'Hindi';

  @override
  String get korean => 'Coréen';

  @override
  String get arabic => 'Arabe';

  @override
  String get turkish => 'Turc';

  @override
  String get slovenian => 'Slovène';

  @override
  String get hebrew => 'Hébreu';

  @override
  String get hidePersistentNotifications =>
      'Masquer les notifications persistantes';

  @override
  String get blockedNotificationApps => 'Applications bloquées';

  @override
  String get blockAppNotifications => 'Bloquer les notifications';

  @override
  String get unblockAppNotifications => 'Débloquer les notifications';

  @override
  String get noBlockedApps => 'Aucune application bloquée';

  @override
  String get persistentNotification => 'Persistante';

  @override
  String get unblockAll => 'Tout débloquer';

  @override
  String get weather => 'Météo';

  @override
  String get showWeatherWarnings => 'Afficher les alertes météo et pluie';

  @override
  String get temperatureUnit => 'Unité de température';

  @override
  String get celsius => 'Celsius (°C)';

  @override
  String get fahrenheit => 'Fahrenheit (°F)';

  @override
  String get breezyWeatherSetupHint =>
      'Installez Breezy Weather et activez le \'Partage local des données\' / \'Gadgetbridge\' dans ses paramètres pour afficher la météo et les alertes de pluie.';

  @override
  String get displayAndScreensaver => 'Affichage et écran de veille';

  @override
  String get notifications => 'Notifications';

  @override
  String get continueWatchingDescription =>
      'Afficher les films et séries récemment regardés sur l\'écran d\'accueil';

  @override
  String get requestPermission => 'Demander l\'autorisation';

  @override
  String get dismiss => 'Ignorer';

  @override
  String get openApp => 'Ouvrir';

  @override
  String get noBlockedAppsDesc =>
      'Toutes les applications sont actuellement autorisées à afficher des notifications';

  @override
  String get notificationsAllowed => 'Notifications autorisées';

  @override
  String get notificationsBlocked => 'Notifications bloquées';

  @override
  String get dpadDismissHint => 'Gauche: Ignorer • OK: Options';

  @override
  String get dpadOptionsHint => 'OK: Options';

  @override
  String get autoAddNewApps => 'Ajouter les nouvelles applications au lanceur';

  @override
  String get whatsNew => 'Nouveautés';

  @override
  String get supportUs => 'Nous soutenir';

  @override
  String get gotIt => 'Compris';

  @override
  String get chineseTraditional => 'Chinois (traditionnel)';

  @override
  String get clockSize => 'Taille de l\'horloge';

  @override
  String get addToFavorites => 'Ajouter aux favoris';

  @override
  String get removeFromFavorites => 'Retirer des favoris';

  @override
  String get setCustomBanner => 'Définir une bannière personnalisée';

  @override
  String get clearCustomBanner => 'Supprimer la bannière personnalisée';

  @override
  String setBannerError(String error) {
    return 'Impossible de définir la bannière : $error';
  }

  @override
  String clearBannerError(String error) {
    return 'Impossible de supprimer la bannière : $error';
  }

  @override
  String get grantUsagePermission => 'Autoriser l\'accès à l\'utilisation';

  @override
  String get daily => 'Quotidien';

  @override
  String get weekly => 'Hebdomadaire';

  @override
  String get monthly => 'Mensuel';

  @override
  String get optionDefault => 'Par défaut';

  @override
  String get styleMinimal => 'Minimaliste';

  @override
  String get stylePremium => 'Premium';

  @override
  String get styleGlow => 'Lueur';

  @override
  String get styleSquircle => 'Supercercle';

  @override
  String get styleClassic => 'Classique';

  @override
  String get styleCapsule => 'Capsule';

  @override
  String get styleBold => 'Gras';

  @override
  String get styleRetro => 'Rétro';

  @override
  String get styleElegant => 'Élégant';

  @override
  String get styleNeon => 'Néon';

  @override
  String get stylePixel => 'Pixel';

  @override
  String get styleDigital => 'Numérique';

  @override
  String get clockMinimalDescription => 'Police fine et élégante';

  @override
  String get clockBoldDescription => 'Police épaisse et très lisible';

  @override
  String get clockRetroDescription => 'Chasse fixe, style terminal rétro';

  @override
  String get clockElegantDescription => 'Police classique à empattements';

  @override
  String get clockNeonDescription => 'Style ultra-fin et lumineux';

  @override
  String get clockPixelDescription => 'Chasse fixe en gras, style arcade';

  @override
  String get clockDigitalDescription => 'Affichage net à chasse fixe';

  @override
  String get clearAll => 'Tout effacer';

  @override
  String get allCaughtUp => 'Vous êtes à jour !';

  @override
  String get noInputs => 'Aucune entrée détectée';

  @override
  String get sectionsReorderHint =>
      'Sélectionnez avec ◄ / ► puis déplacez avec ▲ / ▼';

  @override
  String get noApplicationsFound => 'Aucune application trouvée';

  @override
  String get lastUsed => 'Dernière utilisation';

  @override
  String get customName => 'Nom personnalisé';

  @override
  String get customOption => 'Personnalisé...';

  @override
  String homeButtonFixHint(String setting) {
    return 'Si vous utilisez Google TV, activez « $setting » pour que le bouton Accueil ouvre ce lanceur.';
  }

  @override
  String get selectedAccent => 'Accent sélectionné';

  @override
  String hideAllFrom(String name) {
    return 'Tout masquer de $name';
  }

  @override
  String get playResume => 'Lire / Reprendre';

  @override
  String get cardSize => 'Taille des cartes';

  @override
  String get maximumItems => 'Nombre maximal';

  @override
  String get hideNearlyFinished => 'Masquer les contenus presque terminés';

  @override
  String get playbackProgressBar => 'Barre de progression';

  @override
  String get playbackPercentage => 'Pourcentage de lecture';

  @override
  String get episodeDetails => 'Détails de l\'épisode et de la vidéo';

  @override
  String get continueWatchingApps =>
      'Applications avec « Continuer à regarder »';

  @override
  String blockedCount(int count) {
    return '$count bloquées';
  }

  @override
  String get manage => 'Gérer';

  @override
  String get restoreHiddenPrograms => 'Restaurer les programmes masqués';

  @override
  String hiddenCount(int count) {
    return '$count masqués';
  }

  @override
  String get hiddenProgramsRestored =>
      'Tous les programmes masqués ont été restaurés';

  @override
  String get unlimited => 'Illimité';

  @override
  String itemsCount(int count) {
    return '$count éléments';
  }

  @override
  String get off => 'Désactivé';

  @override
  String get watchNextAccess => 'Accès à Watch Next';

  @override
  String maxItemsDescription(int count) {
    return 'Afficher jusqu\'à $count éléments récents';
  }

  @override
  String get unlimitedDescription => 'Afficher tous les éléments disponibles';

  @override
  String hideThresholdDescription(int percent) {
    return 'Masquer les éléments vus à plus de $percent%';
  }

  @override
  String get hideThresholdOffDescription =>
      'Afficher tous les éléments, quelle que soit la progression';

  @override
  String get blockedFromContinueWatching =>
      'Bloquée dans « Continuer à regarder »';

  @override
  String get allAppsAllowedDescription =>
      'Toutes les applications compatibles peuvent afficher des éléments dans « Continuer à regarder ».';

  @override
  String get unblock => 'Débloquer';

  @override
  String get activeAppsDescription =>
      'Applications qui fournissent actuellement des éléments « Continuer à regarder » sur l\'écran d\'accueil';

  @override
  String get noActiveApps =>
      'Aucune application ne fournit actuellement d\'éléments « Continuer à regarder ». Ils apparaîtront ici dès que des applications compatibles en ajouteront.';

  @override
  String get allInstalledApps => 'Toutes les applications installées';

  @override
  String get allInstalledAppsDescription =>
      'Désactivez une application pour l\'empêcher d\'ajouter des éléments à « Continuer à regarder »';

  @override
  String get blocked => 'Bloquée';

  @override
  String get allowed => 'Autorisée';

  @override
  String deleteSectionTitle(String name) {
    return 'Supprimer « $name » ?';
  }

  @override
  String get deleteSectionDescription =>
      'La section est retirée de l\'écran d\'accueil. Vos applications restent installées.';

  @override
  String emptySectionHint(String action) {
    return 'Maintenez OK sur une application et choisissez « $action » pour l\'ajouter ici.';
  }

  @override
  String get colorPurple => 'Violet';

  @override
  String get colorTeal => 'Sarcelle';

  @override
  String get colorBlue => 'Bleu';

  @override
  String get colorOrange => 'Orange';

  @override
  String get colorPink => 'Rose';

  @override
  String get colorGreen => 'Vert';

  @override
  String get colorWhite => 'Blanc';

  @override
  String get colorYellow => 'Jaune';

  @override
  String get colorRed => 'Rouge';

  @override
  String get colorCyan => 'Cyan';

  @override
  String get colorIndigo => 'Indigo';

  @override
  String get colorLime => 'Citron vert';

  @override
  String get colorAmber => 'Ambre';

  @override
  String get colorRose => 'Rose vif';

  @override
  String get colorIceBlue => 'Bleu glacier';
}
