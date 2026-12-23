// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppLocalizationsUk extends AppLocalizations {
  AppLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get aboutFlauncher => 'Про LTvLauncher';

  @override
  String get addCategory => 'Додати категорію';

  @override
  String get addSection => 'Додати розділ';

  @override
  String get alphabetical => 'За алфавітним порядком';

  @override
  String get appCardHighlightAnimation =>
      'Анімація підсвічування картки застосунку';

  @override
  String get appInfo => 'Відомості про застосунок';

  @override
  String get appKeyClick => 'Звук натискання клавіші';

  @override
  String get applications => 'Застосунки';

  @override
  String get autoHideAppBar => 'Автоматично приховувати панель стану';

  @override
  String get backButtonAction => 'Дія кнопки «Назад»';

  @override
  String get category => 'Категорія';

  @override
  String get categories => 'Категорії';

  @override
  String get columnCount => 'Кількість стовпців';

  @override
  String get date => 'Дата';

  @override
  String get dateAndTimeFormat => 'Формат дати й часу';

  @override
  String get delete => 'Видалити';

  @override
  String get dialogOptionBackButtonActionDoNothing => 'Нічого не робити';

  @override
  String get dialogOptionBackButtonActionShowScreensaver => 'Показати заставку';

  @override
  String get dialogOptionBackButtonActionShowClock => 'Показати годинник';

  @override
  String get dialogTextNoFileExplorer =>
      'Щоб вибрати зображення, установіть файловий менеджер.';

  @override
  String disambiguateCategoryTitle(String title) {
    return '$title (категорія)';
  }

  @override
  String get gradient => 'Градієнт';

  @override
  String get favoriteApps => 'Обрані застосунки';

  @override
  String get grid => 'Сітка';

  @override
  String get height => 'Висота';

  @override
  String get hide => 'Сховати';

  @override
  String get hiddenApplications => 'Приховані застосунки';

  @override
  String get launcherSections => 'Розділи лаунчера';

  @override
  String get layout => 'Розміщення';

  @override
  String get loading => 'Завантаження';

  @override
  String get manual => 'Вручну';

  @override
  String get modifySection => 'Змінити розділ';

  @override
  String get mustNotBeEmpty => 'Поле не може бути порожнім';

  @override
  String get name => 'Назва';

  @override
  String get newSection => 'Новий розділ';

  @override
  String get nonTvApplications => 'Застосунки поза ТБ';

  @override
  String get open => 'Відкрити';

  @override
  String get picture => 'Зображення';

  @override
  String removeFrom(String name) {
    return 'Вилучити з розділу «$name»';
  }

  @override
  String get renameCategory => 'Перейменувати категорію';

  @override
  String get reorder => 'Змінити порядок';

  @override
  String get row => 'Рядок';

  @override
  String get rowHeight => 'Висота рядка';

  @override
  String get save => 'Зберегти';

  @override
  String get spacer => 'Роздільник';

  @override
  String get statusBar => 'Рядок стану';

  @override
  String get settings => 'Налаштування';

  @override
  String get show => 'Показати';

  @override
  String get showCategoryTitles => 'Показувати назви категорій';

  @override
  String get showCategoryAppCount =>
      'Показувати кількість застосунків у категоріях';

  @override
  String get themes => 'Теми';

  @override
  String get hideHighlightOutlineOnHomescreen =>
      'Приховати контур виділення на головному екрані';

  @override
  String get appSelectorTransitionAnimation =>
      'Анімація переходів під час вибору застосунку';

  @override
  String get sort => 'Сортування';

  @override
  String get systemSettings => 'Системні налаштування';

  @override
  String get textEmptyCategory => 'Ця категорія порожня.';

  @override
  String get time => 'Час';

  @override
  String get tvApplications => 'Застосунки для ТБ';

  @override
  String get type => 'Тип';

  @override
  String get uninstall => 'Видалити';

  @override
  String get wallpaper => 'Шпалери';

  @override
  String get withEllipsisAddTo => 'Додати до...';

  @override
  String get timeBasedWallpaper => 'Шпалери залежно від часу доби';

  @override
  String get pickDayWallpaper => 'Вибрати денні шпалери';

  @override
  String get pickNightWallpaper => 'Вибрати нічні шпалери';

  @override
  String get accessibility => 'Доступність';

  @override
  String get defaultLauncherIsDefault =>
      'LTvLauncher є лаунчером за замовчуванням';

  @override
  String get defaultLauncherNotDefault =>
      'LTvLauncher не є лаунчером за замовчуванням';

  @override
  String get setAsDefaultLauncher => 'Установити лаунчером за замовчуванням';

  @override
  String get defaultLauncherDescription =>
      'Якщо установити LTvLauncher лаунчером за замовчуванням, кнопка «Домівка» завжди повертатиме на головний екран LTvLauncher. Телевізор також запускатиметься одразу в LTvLauncher.';

  @override
  String get inputs => 'Джерела сигналу';

  @override
  String get inputSources => 'Джерела сигналів';

  @override
  String get backupAndRestore => 'Резервне копіювання й відновлення';

  @override
  String get exportBackup => 'Експортувати резервну копію';

  @override
  String get importBackup => 'Імпортувати резервну копію';

  @override
  String exportSuccess(String path) {
    return 'Резервну копію успішно експортовано до $path';
  }

  @override
  String get importSuccess => 'Резервну копію успішно імпортовано';

  @override
  String get importConfirm =>
      'Імпортувати резервну копію? Поточні налаштування та компонування буде замінено.';

  @override
  String get noBackupFiles => 'Файли резервних копій не знайдено';

  @override
  String importError(String error) {
    return 'Не вдалося імпортувати резервну копію: $error';
  }

  @override
  String exportError(String error) {
    return 'Не вдалося експортувати резервну копію: $error';
  }

  @override
  String get shareBackup => 'Поділитися резервною копією';

  @override
  String get notificationBell => 'Значок сповіщень';

  @override
  String get autoHideNotificationBell =>
      'Автоматично приховувати значок сповіщень';

  @override
  String get continueWatching => 'Продовжити перегляд';

  @override
  String get showContinueWatchingOnHome =>
      'Показувати «Продовжити перегляд» на головному екрані';

  @override
  String get permissionDeniedContinueWatching =>
      'Для показу «Продовжити перегляд» потрібен дозвіл';

  @override
  String get interface => 'Інтерфейс';

  @override
  String get system => 'Система';

  @override
  String get accentColor => 'Акцентний колір';

  @override
  String get miscellaneous => 'Різне';

  @override
  String get screensaverSettings => 'Налаштування заставки';

  @override
  String get screensaverClockStyle => 'Стиль годинника на заставці';

  @override
  String get screensaverAnimation => 'Анімація заставки';

  @override
  String get screensaverAnimationBounce => 'Відбивання DVD';

  @override
  String get screensaverAnimationBounceSubtitle =>
      'Класичне відбивання логотипа DVD з зміною кольору біля країв';

  @override
  String get screensaverAnimationFade => 'Мінімальне згасання';

  @override
  String get screensaverAnimationFadeSubtitle =>
      'Плавне згасання й поява в нових позиціях';

  @override
  String get screensaverAnimationScatter => 'Розсіювання символів';

  @override
  String get screensaverAnimationScatterSubtitle =>
      'Жваві символи, що відскакують';

  @override
  String get dataUsagePeriod => 'Період обліку трафіку';

  @override
  String get notificationAccess => 'Доступ до сповіщень';

  @override
  String get granted => 'Надано';

  @override
  String get permissionRequired => 'Потрібен дозвіл';

  @override
  String get systemWidePopupAlert => 'Системне спливне сповіщення';

  @override
  String get overlayPermissionRequired =>
      'Потрібен дозвіл на показ поверх інших застосунків';

  @override
  String get enabled => 'Увімкнено';

  @override
  String get disabled => 'Вимкнено';

  @override
  String get showAppNamesBelowIcons =>
      'Показувати назви застосунків під піктограмами';

  @override
  String get dataUsage => 'Використання даних';

  @override
  String get networkIndicator => 'Індикатор мережі';

  @override
  String get homeButtonFix => 'Виправлення кнопки «Домівка» (Google TV)';

  @override
  String get startOnBoot => 'Запускати разом із системою (Google TV / Fire TV)';

  @override
  String get appLanguage => 'Мова інтерфейсу';

  @override
  String get systemDefault => 'Мова системи';

  @override
  String get english => 'Англійська';

  @override
  String get spanish => 'Іспанська';

  @override
  String get ukrainian => 'Українська';

  @override
  String get chinese => 'Китайська';

  @override
  String get french => 'Французька';

  @override
  String get german => 'Німецька';

  @override
  String get japanese => 'Японська';

  @override
  String get portuguese => 'Португальська';

  @override
  String get russian => 'Російська';

  @override
  String get italian => 'Італійська';

  @override
  String get hindi => 'Гінді';

  @override
  String get korean => 'Корейська';

  @override
  String get arabic => 'Арабська';

  @override
  String get turkish => 'Турецька';

  @override
  String get slovenian => 'Словенська';

  @override
  String get hebrew => 'Іврит';

  @override
  String get hidePersistentNotifications => 'Приховувати постійні сповіщення';

  @override
  String get blockedNotificationApps => 'Заблоковані застосунки';

  @override
  String get blockAppNotifications => 'Блокувати сповіщення';

  @override
  String get unblockAppNotifications => 'Розблокувати сповіщення';

  @override
  String get noBlockedApps => 'Немає заблокованих застосунків';

  @override
  String get persistentNotification => 'Постійне';

  @override
  String get unblockAll => 'Розблокувати всі';

  @override
  String get weather => 'Погода';

  @override
  String get showWeatherWarnings => 'Показувати погодні й дощові попередження';

  @override
  String get temperatureUnit => 'Одиниця температури';

  @override
  String get celsius => 'Цельсій (°C)';

  @override
  String get fahrenheit => 'Фаренгейт (°F)';

  @override
  String get breezyWeatherSetupHint =>
      'Установіть Breezy Weather і ввімкніть «Локальний обмін даними» або «Gadgetbridge» у його налаштуваннях, щоб переглядати погодні й дощові попередження.';

  @override
  String get displayAndScreensaver => 'Екран і заставка';

  @override
  String get notifications => 'Сповіщення';

  @override
  String get continueWatchingDescription =>
      'Показувати нещодавно переглянуті фільми й телешоу з підтримуваних застосунків на головному екрані';

  @override
  String get requestPermission => 'Запитати дозвіл';

  @override
  String get dismiss => 'Закрити';

  @override
  String get openApp => 'Відкрити';

  @override
  String get noBlockedAppsDesc =>
      'Усі застосунки наразі можуть показувати сповіщення';

  @override
  String get notificationsAllowed => 'Сповіщення дозволено';

  @override
  String get notificationsBlocked => 'Сповіщення заблоковано';

  @override
  String get dpadDismissHint => 'Ліворуч: закрити • OK: параметри';

  @override
  String get dpadOptionsHint => 'OK: параметри';

  @override
  String get autoAddNewApps =>
      'Додавати щойно встановлені застосунки до лаунчера';

  @override
  String get whatsNew => 'Що нового';

  @override
  String get supportUs => 'Підтримати проєкт';

  @override
  String get gotIt => 'Зрозуміло';

  @override
  String get chineseTraditional => 'Китайська (традиційна)';

  @override
  String get clockSize => 'Розмір годинника';

  @override
  String get addToFavorites => 'Додати до обраного';

  @override
  String get removeFromFavorites => 'Вилучити з обраного';

  @override
  String get setCustomBanner => 'Установити власний банер';

  @override
  String get clearCustomBanner => 'Прибрати власний банер';

  @override
  String setBannerError(String error) {
    return 'Не вдалося встановити банер: $error';
  }

  @override
  String clearBannerError(String error) {
    return 'Не вдалося прибрати банер: $error';
  }

  @override
  String get grantUsagePermission => 'Надати доступ до статистики';

  @override
  String get daily => 'Щодня';

  @override
  String get weekly => 'Щотижня';

  @override
  String get monthly => 'Щомісяця';

  @override
  String get optionDefault => 'Типово';

  @override
  String get styleMinimal => 'Мінімалізм';

  @override
  String get stylePremium => 'Преміум';

  @override
  String get styleGlow => 'Сяйво';

  @override
  String get styleSquircle => 'Супереліпс';

  @override
  String get styleClassic => 'Класика';

  @override
  String get styleCapsule => 'Капсула';

  @override
  String get styleBold => 'Жирний';

  @override
  String get styleRetro => 'Ретро';

  @override
  String get styleElegant => 'Елегантний';

  @override
  String get styleNeon => 'Неон';

  @override
  String get stylePixel => 'Піксель';

  @override
  String get styleDigital => 'Цифровий';

  @override
  String get clockMinimalDescription => 'Тонкий елегантний шрифт';

  @override
  String get clockBoldDescription => 'Товстий, добре помітний шрифт';

  @override
  String get clockRetroDescription => 'Моноширинний, у стилі ретротермінала';

  @override
  String get clockElegantDescription => 'Класичний шрифт із зарубками';

  @override
  String get clockNeonDescription => 'Надтонкий сяйний стиль';

  @override
  String get clockPixelDescription => 'Жирний моноширинний, у дусі аркад';

  @override
  String get clockDigitalDescription => 'Чіткий моноширинний дисплей';

  @override
  String get clearAll => 'Очистити все';

  @override
  String get allCaughtUp => 'Нових сповіщень немає!';

  @override
  String get noInputs => 'Входів не виявлено';

  @override
  String get sectionsReorderHint =>
      'Виберіть за допомогою ◄ / ►, потім переміщуйте за допомогою ▲ / ▼';

  @override
  String get noApplicationsFound => 'Застосунків не знайдено';

  @override
  String get lastUsed => 'Останнє використання';

  @override
  String get customName => 'Власна назва';

  @override
  String get customOption => 'Власна...';

  @override
  String homeButtonFixHint(String setting) {
    return 'Якщо у вас Google TV, увімкніть «$setting», щоб кнопка «Домівка» відкривала цей лаунчер.';
  }

  @override
  String get selectedAccent => 'Вибраний колір';

  @override
  String hideAllFrom(String name) {
    return 'Приховати все з $name';
  }

  @override
  String get playResume => 'Дивитися / Продовжити';

  @override
  String get cardSize => 'Розмір карток';

  @override
  String get maximumItems => 'Максимум елементів';

  @override
  String get hideNearlyFinished => 'Приховувати майже переглянуте';

  @override
  String get playbackProgressBar => 'Смуга поступу';

  @override
  String get playbackPercentage => 'Відсоток перегляду';

  @override
  String get episodeDetails => 'Відомості про серію та відео';

  @override
  String get continueWatchingApps => 'Застосунки в «Продовжити перегляд»';

  @override
  String blockedCount(int count) {
    return 'Заблоковано: $count';
  }

  @override
  String get manage => 'Керувати';

  @override
  String get restoreHiddenPrograms => 'Повернути приховані програми';

  @override
  String hiddenCount(int count) {
    return 'Приховано: $count';
  }

  @override
  String get hiddenProgramsRestored => 'Усі приховані програми повернено';

  @override
  String get unlimited => 'Без обмежень';

  @override
  String itemsCount(int count) {
    return 'Елементів: $count';
  }

  @override
  String get off => 'Вимк.';

  @override
  String get watchNextAccess => 'Доступ до Watch Next';

  @override
  String maxItemsDescription(int count) {
    return 'Показувати недавніх елементів, не більше: $count';
  }

  @override
  String get unlimitedDescription => 'Показувати всі доступні елементи';

  @override
  String hideThresholdDescription(int percent) {
    return 'Приховувати переглянуте більш ніж на $percent%';
  }

  @override
  String get hideThresholdOffDescription =>
      'Показувати всі елементи незалежно від поступу';

  @override
  String get blockedFromContinueWatching =>
      'Заблоковано в «Продовжити перегляд»';

  @override
  String get allAppsAllowedDescription =>
      'Усі підтримувані застосунки можуть показувати елементи в «Продовжити перегляд».';

  @override
  String get unblock => 'Розблокувати';

  @override
  String get activeAppsDescription =>
      'Застосунки, які зараз додають елементи до «Продовжити перегляд» на головному екрані';

  @override
  String get noActiveApps =>
      'Зараз жоден застосунок не додає елементів до «Продовжити перегляд». Вони з’являться тут, коли їх додадуть підтримувані застосунки.';

  @override
  String get allInstalledApps => 'Усі встановлені застосунки';

  @override
  String get allInstalledAppsDescription =>
      'Вимкніть застосунок, щоб він не додавав елементи до «Продовжити перегляд»';

  @override
  String get blocked => 'Заблоковано';

  @override
  String get allowed => 'Дозволено';

  @override
  String deleteSectionTitle(String name) {
    return 'Видалити «$name»?';
  }

  @override
  String get deleteSectionDescription =>
      'Розділ зникне з головного екрана. Застосунки залишаться встановленими.';

  @override
  String emptySectionHint(String action) {
    return 'Утримуйте OK на застосунку й виберіть «$action», щоб додати його сюди.';
  }

  @override
  String get colorPurple => 'Фіолетовий';

  @override
  String get colorTeal => 'Бірюзовий';

  @override
  String get colorBlue => 'Синій';

  @override
  String get colorOrange => 'Помаранчевий';

  @override
  String get colorPink => 'Рожевий';

  @override
  String get colorGreen => 'Зелений';

  @override
  String get colorWhite => 'Білий';

  @override
  String get colorYellow => 'Жовтий';

  @override
  String get colorRed => 'Червоний';

  @override
  String get colorCyan => 'Блакитний';

  @override
  String get colorIndigo => 'Індиго';

  @override
  String get colorLime => 'Лаймовий';

  @override
  String get colorAmber => 'Бурштиновий';

  @override
  String get colorRose => 'Рожево-червоний';

  @override
  String get colorIceBlue => 'Крижаний синій';
}
