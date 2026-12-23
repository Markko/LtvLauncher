// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hebrew (`he`).
class AppLocalizationsHe extends AppLocalizations {
  AppLocalizationsHe([String locale = 'he']) : super(locale);

  @override
  String get aboutFlauncher => 'אודות LTvLauncher';

  @override
  String get addCategory => 'הוספת קטגוריה';

  @override
  String get addSection => 'הוספת מקטע';

  @override
  String get alphabetical => 'לפי סדר אלפביתי';

  @override
  String get appCardHighlightAnimation => 'אנימציית הדגשת כרטיס אפליקציה';

  @override
  String get appInfo => 'פרטי אפליקציה';

  @override
  String get appKeyClick => 'צליל לחיצה בהקשת מקש';

  @override
  String get applications => 'אפליקציות';

  @override
  String get autoHideAppBar => 'הסתרה אוטומטית של שורת המצב';

  @override
  String get backButtonAction => 'פעולת כפתור חזרה';

  @override
  String get category => 'קטגוריה';

  @override
  String get categories => 'קטגוריות';

  @override
  String get columnCount => 'מספר עמודות';

  @override
  String get date => 'תאריך';

  @override
  String get dateAndTimeFormat => 'תבנית תאריך ושעה';

  @override
  String get delete => 'מחיקה';

  @override
  String get dialogOptionBackButtonActionDoNothing => 'אל תעשה דבר';

  @override
  String get dialogOptionBackButtonActionShowScreensaver => 'הצגת שומר מסך';

  @override
  String get dialogOptionBackButtonActionShowClock => 'הצגת שעון';

  @override
  String get dialogTextNoFileExplorer =>
      'נא להתקין סייר קבצים כדי לבחור תמונה.';

  @override
  String disambiguateCategoryTitle(String title) {
    return '$title (קטגוריה)';
  }

  @override
  String get gradient => 'גרדיאנט';

  @override
  String get favoriteApps => 'אפליקציות מועדפות';

  @override
  String get grid => 'רשת';

  @override
  String get height => 'גובה';

  @override
  String get hide => 'הסתרה';

  @override
  String get hiddenApplications => 'אפליקציות מוסתרות';

  @override
  String get launcherSections => 'מקטעים';

  @override
  String get layout => 'פריסה';

  @override
  String get loading => 'טוען...';

  @override
  String get manual => 'ידני';

  @override
  String get modifySection => 'עריכת מקטע';

  @override
  String get mustNotBeEmpty => 'אינו יכול להיות ריק';

  @override
  String get name => 'שם';

  @override
  String get newSection => 'מקטע חדש';

  @override
  String get nonTvApplications => 'אפליקציות שאינן לטלוויזיה';

  @override
  String get open => 'פתיחה';

  @override
  String get picture => 'תמונה';

  @override
  String removeFrom(String name) {
    return 'הסרה מ-$name';
  }

  @override
  String get renameCategory => 'שינוי שם קטגוריה';

  @override
  String get reorder => 'שינוי סדר';

  @override
  String get row => 'שורה';

  @override
  String get rowHeight => 'גובה שורה';

  @override
  String get save => 'שמירה';

  @override
  String get spacer => 'מרווח';

  @override
  String get statusBar => 'שורת מצב';

  @override
  String get settings => 'הגדרות';

  @override
  String get show => 'הצגה';

  @override
  String get showCategoryTitles => 'הצגת שמות קטגוריות';

  @override
  String get showCategoryAppCount => 'הצגת מספר אפליקציות בקטגוריות';

  @override
  String get themes => 'ערכות נושא';

  @override
  String get hideHighlightOutlineOnHomescreen => 'הסתרת מסגרת הדגשה במסך הבית';

  @override
  String get appSelectorTransitionAnimation => 'אנימציית מעבר בבחירת אפליקציות';

  @override
  String get sort => 'מיון';

  @override
  String get systemSettings => 'הגדרות מערכת';

  @override
  String get textEmptyCategory => 'קטגוריה זו ריקה.';

  @override
  String get time => 'שעה';

  @override
  String get tvApplications => 'אפליקציות טלוויזיה';

  @override
  String get type => 'סוג';

  @override
  String get uninstall => 'הסרת התקנה';

  @override
  String get wallpaper => 'טפט';

  @override
  String get withEllipsisAddTo => 'הוספה אל...';

  @override
  String get timeBasedWallpaper => 'טפט מבוסס זמן';

  @override
  String get pickDayWallpaper => 'בחירת טפט ליום';

  @override
  String get pickNightWallpaper => 'בחירת טפט ללילה';

  @override
  String get accessibility => 'נגישות';

  @override
  String get defaultLauncherIsDefault =>
      'LTvLauncher הוא מסך הבית המוגדר כברירת מחדל';

  @override
  String get defaultLauncherNotDefault =>
      'LTvLauncher אינו מוגדר כמסך הבית כברירת מחדל';

  @override
  String get setAsDefaultLauncher => 'הגדרה כמסך הבית כברירת מחדל';

  @override
  String get defaultLauncherDescription =>
      'כאשר מוגדר כמסך הבית כברירת מחדל, כפתור הבית תמיד יחזיר אל LTvLauncher. הטלוויזיה גם תופעל ישירות לתוך LTvLauncher.';

  @override
  String get inputs => 'כניסות';

  @override
  String get inputSources => 'מקורות קלט';

  @override
  String get backupAndRestore => 'גיבוי ושחזור';

  @override
  String get exportBackup => 'ייצוא גיבוי';

  @override
  String get importBackup => 'ייבוא גיבוי';

  @override
  String exportSuccess(String path) {
    return 'הגיבוי יוצא בהצלחה אל $path';
  }

  @override
  String get importSuccess => 'הגיבוי יובא בהצלחה';

  @override
  String get importConfirm =>
      'האם אתה בטוח שברצונך לייבא את הגיבוי? פעולה זו תחליף את ההגדרות והפריסה הנוכחיות שלך.';

  @override
  String get noBackupFiles => 'לא נמצאו קבצי גיבוי';

  @override
  String importError(String error) {
    return 'ייבוא הגיבוי נכשל: $error';
  }

  @override
  String exportError(String error) {
    return 'ייצוא הגיבוי נכשל: $error';
  }

  @override
  String get shareBackup => 'שיתוף גיבוי';

  @override
  String get notificationBell => 'פעמון התראות';

  @override
  String get autoHideNotificationBell => 'הסתרה אוטומטית של פעמון ההתראות';

  @override
  String get continueWatching => 'המשך צפייה';

  @override
  String get showContinueWatchingOnHome => 'הצגת \'המשך צפייה\' במסך הבית';

  @override
  String get permissionDeniedContinueWatching =>
      'נדרשת הרשאה להצגת \'המשך צפייה\'';

  @override
  String get interface => 'ממשק';

  @override
  String get system => 'מערכת';

  @override
  String get accentColor => 'צבע הדגשה';

  @override
  String get miscellaneous => 'שונות';

  @override
  String get screensaverSettings => 'הגדרות שומר מסך';

  @override
  String get screensaverClockStyle => 'סגנון שעון שומר מסך';

  @override
  String get screensaverAnimation => 'אנימציית שומר מסך';

  @override
  String get screensaverAnimationBounce => 'הקפצת DVD';

  @override
  String get screensaverAnimationBounceSubtitle =>
      'הקפצה קלאסית של לוגו DVD מרחף עם שינויי צבע בקירות';

  @override
  String get screensaverAnimationFade => 'עמעום מינימלי';

  @override
  String get screensaverAnimationFadeSubtitle =>
      'עמעום חלק פנימה והחוצה במיקומים חדשים';

  @override
  String get screensaverAnimationScatter => 'פיזור תווים';

  @override
  String get screensaverAnimationScatterSubtitle => 'תווים קופצים ומשעשעים';

  @override
  String get dataUsagePeriod => 'תקופת שימוש בנתונים';

  @override
  String get notificationAccess => 'גישה להתראות';

  @override
  String get granted => 'אושר';

  @override
  String get permissionRequired => 'נדרשת הרשאה';

  @override
  String get systemWidePopupAlert => 'התראת חלון קופץ בכלל המערכת';

  @override
  String get overlayPermissionRequired =>
      'נדרשת הרשאת תצוגה מעל יישומים אחרים (Overlay)';

  @override
  String get enabled => 'מופעל';

  @override
  String get disabled => 'מושבת';

  @override
  String get showAppNamesBelowIcons => 'הצגת שמות אפליקציות מתחת לסמלים';

  @override
  String get dataUsage => 'שימוש בנתונים';

  @override
  String get networkIndicator => 'מחוון רשת';

  @override
  String get homeButtonFix => 'תיקון כפתור הבית (Google TV)';

  @override
  String get startOnBoot => 'הפעלה בעת אתחול המכשיר (Google TV / Fire TV)';

  @override
  String get appLanguage => 'שפה';

  @override
  String get systemDefault => 'ברירת מחדל של המערכת';

  @override
  String get english => 'אנגלית';

  @override
  String get spanish => 'ספרדית';

  @override
  String get ukrainian => 'אוקראינית';

  @override
  String get chinese => 'סינית';

  @override
  String get french => 'צרפתית';

  @override
  String get german => 'גרמנית';

  @override
  String get japanese => 'יפנית';

  @override
  String get portuguese => 'פורטוגזית';

  @override
  String get russian => 'רוסית';

  @override
  String get italian => 'איטלקית';

  @override
  String get hindi => 'הינדי';

  @override
  String get korean => 'קוריאנית';

  @override
  String get arabic => 'ערבית';

  @override
  String get turkish => 'טורקית';

  @override
  String get slovenian => 'סלובנית';

  @override
  String get hebrew => 'עברית';

  @override
  String get hidePersistentNotifications => 'הסתרת התראות קבועות';

  @override
  String get blockedNotificationApps => 'אפליקציות חסומות';

  @override
  String get blockAppNotifications => 'חסימת התראות';

  @override
  String get unblockAppNotifications => 'ביטול חסימת התראות';

  @override
  String get noBlockedApps => 'אין אפליקציות חסומות';

  @override
  String get persistentNotification => 'קבוע';

  @override
  String get unblockAll => 'ביטול כל החסימות';

  @override
  String get weather => 'מזג אוויר';

  @override
  String get showWeatherWarnings => 'הצגת התראות מזג אוויר וגשם';

  @override
  String get temperatureUnit => 'יחידת טמפרטורה';

  @override
  String get celsius => 'צלזיוס (°C)';

  @override
  String get fahrenheit => 'פרנהייט (°F)';

  @override
  String get breezyWeatherSetupHint =>
      'יש להתקין את Breezy Weather ולהפעיל את \'Local data sharing\' / \'Gadgetbridge\' בהגדרות שלו כדי לראות התראות מזג אוויר וגשם.';

  @override
  String get displayAndScreensaver => 'תצוגה ושומר מסך';

  @override
  String get notifications => 'התראות';

  @override
  String get continueWatchingDescription =>
      'הצגת סרטים ותוכניות טלוויזיה שנצפו לאחרונה מאפליקציות נתמכות במסך הבית שלך';

  @override
  String get requestPermission => 'בקשת הרשאה';

  @override
  String get dismiss => 'התעלמות';

  @override
  String get openApp => 'פתיחה';

  @override
  String get noBlockedAppsDesc => 'כל האפליקציות מורשות כרגע להציג התראות';

  @override
  String get notificationsAllowed => 'התראות מורשות';

  @override
  String get notificationsBlocked => 'התראות חסומות';

  @override
  String get dpadDismissHint => 'שמאל: התעלמות • אישור: אפשרויות';

  @override
  String get dpadOptionsHint => 'אישור: אפשרויות';

  @override
  String get autoAddNewApps => 'הוספת אפליקציות חדשות שהותקנו למסך הבית';

  @override
  String get whatsNew => 'מה חדש';

  @override
  String get supportUs => 'תמכו בנו';

  @override
  String get gotIt => 'הבנתי';

  @override
  String get chineseTraditional => 'סינית (מסורתית)';

  @override
  String get clockSize => 'גודל השעון';

  @override
  String get addToFavorites => 'הוספה למועדפים';

  @override
  String get removeFromFavorites => 'הסרה מהמועדפים';

  @override
  String get setCustomBanner => 'הגדרת באנר מותאם אישית';

  @override
  String get clearCustomBanner => 'הסרת הבאנר המותאם אישית';

  @override
  String setBannerError(String error) {
    return 'הגדרת הבאנר נכשלה: $error';
  }

  @override
  String clearBannerError(String error) {
    return 'הסרת הבאנר נכשלה: $error';
  }

  @override
  String get grantUsagePermission => 'מתן הרשאת שימוש';

  @override
  String get daily => 'יומי';

  @override
  String get weekly => 'שבועי';

  @override
  String get monthly => 'חודשי';

  @override
  String get optionDefault => 'ברירת מחדל';

  @override
  String get styleMinimal => 'מינימלי';

  @override
  String get stylePremium => 'פרימיום';

  @override
  String get styleGlow => 'זוהר';

  @override
  String get styleSquircle => 'ריבוע מעוגל';

  @override
  String get styleClassic => 'קלאסי';

  @override
  String get styleCapsule => 'קפסולה';

  @override
  String get styleBold => 'מודגש';

  @override
  String get styleRetro => 'רטרו';

  @override
  String get styleElegant => 'אלגנטי';

  @override
  String get styleNeon => 'ניאון';

  @override
  String get stylePixel => 'פיקסל';

  @override
  String get styleDigital => 'דיגיטלי';

  @override
  String get clockMinimalDescription => 'גופן דק ואלגנטי';

  @override
  String get clockBoldDescription => 'גופן עבה וברור מאוד';

  @override
  String get clockRetroDescription => 'רוחב קבוע, סגנון מסוף רטרו';

  @override
  String get clockElegantDescription => 'גופן סריף קלאסי';

  @override
  String get clockNeonDescription => 'סגנון זוהר ודק במיוחד';

  @override
  String get clockPixelDescription => 'רוחב קבוע מודגש, בסגנון ארקייד';

  @override
  String get clockDigitalDescription => 'תצוגה נקייה ברוחב קבוע';

  @override
  String get clearAll => 'ניקוי הכול';

  @override
  String get allCaughtUp => 'אין התראות חדשות!';

  @override
  String get noInputs => 'לא זוהו כניסות';

  @override
  String get sectionsReorderHint =>
      'בחרו עם ◄ / ► ואז השתמשו ב-▲ / ▼ לשינוי הסדר';

  @override
  String get noApplicationsFound => 'לא נמצאו אפליקציות';

  @override
  String get lastUsed => 'שימוש אחרון';

  @override
  String get customName => 'שם מותאם אישית';

  @override
  String get customOption => 'מותאם אישית...';

  @override
  String homeButtonFixHint(String setting) {
    return 'אם אתם משתמשים ב-Google TV, הפעילו את \"$setting\" כדי שכפתור הבית יפתח את המשגר הזה.';
  }

  @override
  String get selectedAccent => 'הצבע שנבחר';

  @override
  String hideAllFrom(String name) {
    return 'הסתרת הכול מ-$name';
  }

  @override
  String get playResume => 'הפעלה / המשך';

  @override
  String get cardSize => 'גודל כרטיס';

  @override
  String get maximumItems => 'מספר פריטים מרבי';

  @override
  String get hideNearlyFinished => 'הסתרת פריטים שכמעט הסתיימו';

  @override
  String get playbackProgressBar => 'סרגל התקדמות';

  @override
  String get playbackPercentage => 'אחוז צפייה';

  @override
  String get episodeDetails => 'פרטי פרק וסרטון';

  @override
  String get continueWatchingApps => 'אפליקציות עם המשך צפייה';

  @override
  String blockedCount(int count) {
    return '$count חסומות';
  }

  @override
  String get manage => 'ניהול';

  @override
  String get restoreHiddenPrograms => 'שחזור תוכניות מוסתרות';

  @override
  String hiddenCount(int count) {
    return '$count מוסתרות';
  }

  @override
  String get hiddenProgramsRestored => 'כל התוכניות המוסתרות שוחזרו';

  @override
  String get unlimited => 'ללא הגבלה';

  @override
  String itemsCount(int count) {
    return '$count פריטים';
  }

  @override
  String get off => 'כבוי';

  @override
  String get watchNextAccess => 'גישה ל-Watch Next';

  @override
  String maxItemsDescription(int count) {
    return 'הצגת עד $count פריטים אחרונים';
  }

  @override
  String get unlimitedDescription => 'הצגת כל הפריטים הזמינים';

  @override
  String hideThresholdDescription(int percent) {
    return 'הסתרת פריטים שנצפו מעבר ל-$percent%';
  }

  @override
  String get hideThresholdOffDescription => 'הצגת כל הפריטים ללא קשר להתקדמות';

  @override
  String get blockedFromContinueWatching => 'חסומה בהמשך צפייה';

  @override
  String get allAppsAllowedDescription =>
      'כל האפליקציות הנתמכות יכולות להציג פריטים בהמשך צפייה.';

  @override
  String get unblock => 'ביטול חסימה';

  @override
  String get activeAppsDescription =>
      'אפליקציות שמספקות כעת פריטי המשך צפייה במסך הבית';

  @override
  String get noActiveApps =>
      'אף אפליקציה לא מספקת כעת פריטי המשך צפייה. כשאפליקציות נתמכות יוסיפו פריטים, הם יופיעו כאן.';

  @override
  String get allInstalledApps => 'כל האפליקציות המותקנות';

  @override
  String get allInstalledAppsDescription =>
      'כבו אפליקציה כדי למנוע ממנה להוסיף פריטים להמשך צפייה';

  @override
  String get blocked => 'חסומה';

  @override
  String get allowed => 'מותרת';

  @override
  String deleteSectionTitle(String name) {
    return 'למחוק את \"$name\"?';
  }

  @override
  String get deleteSectionDescription =>
      'המקטע יוסר ממסך הבית. האפליקציות יישארו מותקנות.';

  @override
  String emptySectionHint(String action) {
    return 'לחצו לחיצה ארוכה על OK באפליקציה ובחרו \"$action\" כדי להוסיף אותה לכאן.';
  }

  @override
  String get colorPurple => 'סגול';

  @override
  String get colorTeal => 'ירקרק-כחול';

  @override
  String get colorBlue => 'כחול';

  @override
  String get colorOrange => 'כתום';

  @override
  String get colorPink => 'ורוד';

  @override
  String get colorGreen => 'ירוק';

  @override
  String get colorWhite => 'לבן';

  @override
  String get colorYellow => 'צהוב';

  @override
  String get colorRed => 'אדום';

  @override
  String get colorCyan => 'ציאן';

  @override
  String get colorIndigo => 'אינדיגו';

  @override
  String get colorLime => 'ליים';

  @override
  String get colorAmber => 'ענבר';

  @override
  String get colorRose => 'ורוד-אדום';

  @override
  String get colorIceBlue => 'כחול קרח';
}
