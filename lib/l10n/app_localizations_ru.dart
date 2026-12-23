// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get aboutFlauncher => 'О программе LTvLauncher';

  @override
  String get addCategory => 'Добавить категорию';

  @override
  String get addSection => 'Добавить раздел';

  @override
  String get alphabetical => 'По алфавиту';

  @override
  String get appCardHighlightAnimation =>
      'Анимация выделения карточки приложения';

  @override
  String get appInfo => 'Информация о приложении';

  @override
  String get appKeyClick => 'Звук нажатия клавиши';

  @override
  String get applications => 'Приложения';

  @override
  String get autoHideAppBar => 'Автоскрытие строки состояния';

  @override
  String get backButtonAction => 'Действие кнопки назад';

  @override
  String get category => 'Категория';

  @override
  String get categories => 'Категории';

  @override
  String get columnCount => 'Количество столбцов';

  @override
  String get date => 'Дата';

  @override
  String get dateAndTimeFormat => 'Формат даты и времени';

  @override
  String get delete => 'Удалить';

  @override
  String get dialogOptionBackButtonActionDoNothing => 'Ничего не делать';

  @override
  String get dialogOptionBackButtonActionShowScreensaver => 'Показать заставку';

  @override
  String get dialogOptionBackButtonActionShowClock => 'Показать часы';

  @override
  String get dialogTextNoFileExplorer =>
      'Пожалуйста, установите файловый менеджер, чтобы выбрать изображение.';

  @override
  String disambiguateCategoryTitle(String title) {
    return '$title (Категория)';
  }

  @override
  String get gradient => 'Градиент';

  @override
  String get favoriteApps => 'Избранные приложения';

  @override
  String get grid => 'Сетка';

  @override
  String get height => 'Высота';

  @override
  String get hide => 'Скрыть';

  @override
  String get hiddenApplications => 'Скрытые приложения';

  @override
  String get launcherSections => 'Разделы';

  @override
  String get layout => 'Макет';

  @override
  String get loading => 'Загрузка';

  @override
  String get manual => 'Вручную';

  @override
  String get modifySection => 'Изменить раздел';

  @override
  String get mustNotBeEmpty => 'Не должно быть пустым';

  @override
  String get name => 'Имя';

  @override
  String get newSection => 'Новый раздел';

  @override
  String get nonTvApplications => 'Приложения не для ТВ';

  @override
  String get open => 'Открыть';

  @override
  String get picture => 'Изображение';

  @override
  String removeFrom(String name) {
    return 'Удалить из $name';
  }

  @override
  String get renameCategory => 'Переименовать категорию';

  @override
  String get reorder => 'Изменить порядок';

  @override
  String get row => 'Строка';

  @override
  String get rowHeight => 'Высота строки';

  @override
  String get save => 'Сохранить';

  @override
  String get spacer => 'Разделитель';

  @override
  String get statusBar => 'Строка состояния';

  @override
  String get settings => 'Настройки';

  @override
  String get show => 'Показать';

  @override
  String get showCategoryTitles => 'Показывать заголовки категорий';

  @override
  String get showCategoryAppCount =>
      'Показывать количество приложений в категориях';

  @override
  String get themes => 'Темы';

  @override
  String get hideHighlightOutlineOnHomescreen =>
      'Скрыть контур выделения на главном экране';

  @override
  String get appSelectorTransitionAnimation =>
      'Анимация перехода селектора приложений';

  @override
  String get sort => 'Сортировать';

  @override
  String get systemSettings => 'Системные настройки';

  @override
  String get textEmptyCategory => 'Эта категория пуста.';

  @override
  String get time => 'Время';

  @override
  String get tvApplications => 'ТВ-приложения';

  @override
  String get type => 'Тип';

  @override
  String get uninstall => 'Удалить';

  @override
  String get wallpaper => 'Обои';

  @override
  String get withEllipsisAddTo => 'Добавить в...';

  @override
  String get timeBasedWallpaper => 'Обои в зависимости от времени';

  @override
  String get pickDayWallpaper => 'Выбрать дневные обои';

  @override
  String get pickNightWallpaper => 'Выбрать ночные обои';

  @override
  String get accessibility => 'Специальные возможности';

  @override
  String get defaultLauncherIsDefault =>
      'LTvLauncher является лаунчером по умолчанию';

  @override
  String get defaultLauncherNotDefault =>
      'LTvLauncher не является лаунчером по умолчанию';

  @override
  String get setAsDefaultLauncher => 'Установить как лаунчер по умолчанию';

  @override
  String get defaultLauncherDescription =>
      'При установке в качестве лаунчера по умолчанию кнопка «Домой» всегда будет возвращать к LTvLauncher. ТВ также будет загружаться напрямую в LTvLauncher.';

  @override
  String get inputs => 'Входы';

  @override
  String get inputSources => 'Источники ввода';

  @override
  String get backupAndRestore => 'Резервное копирование и восстановление';

  @override
  String get exportBackup => 'Экспорт резервной копии';

  @override
  String get importBackup => 'Импорт резервной копии';

  @override
  String exportSuccess(String path) {
    return 'Резервная копия успешно экспортирована в $path';
  }

  @override
  String get importSuccess => 'Резервная копия успешно импортирована';

  @override
  String get importConfirm =>
      'Вы уверены, что хотите импортировать резервную копию? Это перезапишет ваши текущие настройки и макет.';

  @override
  String get noBackupFiles => 'Файлы резервных копий не найдены';

  @override
  String importError(String error) {
    return 'Не удалось импортировать резервную копию: $error';
  }

  @override
  String exportError(String error) {
    return 'Не удалось экспортировать резервную копию: $error';
  }

  @override
  String get shareBackup => 'Поделиться резервной копией';

  @override
  String get notificationBell => 'Колокольчик уведомлений';

  @override
  String get autoHideNotificationBell => 'Автоскрытие колокольчика уведомлений';

  @override
  String get continueWatching => 'Продолжить просмотр';

  @override
  String get showContinueWatchingOnHome =>
      'Показывать «Продолжить просмотр» на главном экране';

  @override
  String get permissionDeniedContinueWatching =>
      'Требуется разрешение для показа «Продолжить просмотр»';

  @override
  String get interface => 'Интерфейс';

  @override
  String get system => 'Система';

  @override
  String get accentColor => 'Акцентный цвет';

  @override
  String get miscellaneous => 'Разное';

  @override
  String get screensaverSettings => 'Настройки заставки';

  @override
  String get screensaverClockStyle => 'Стиль часов заставки';

  @override
  String get screensaverAnimation => 'Анимация заставки';

  @override
  String get screensaverAnimationBounce => 'Отскок DVD';

  @override
  String get screensaverAnimationBounceSubtitle =>
      'Классический отскок логотипа DVD со сменой цвета у границ';

  @override
  String get screensaverAnimationFade => 'Плавное затухание';

  @override
  String get screensaverAnimationFadeSubtitle =>
      'Плавное исчезновение и появление на новых позициях';

  @override
  String get screensaverAnimationScatter => 'Рассыпание символов';

  @override
  String get screensaverAnimationScatterSubtitle => 'Игривые прыгающие символы';

  @override
  String get dataUsagePeriod => 'Период использования данных';

  @override
  String get notificationAccess => 'Доступ к уведомлениям';

  @override
  String get granted => 'Предоставлено';

  @override
  String get permissionRequired => 'Требуется разрешение';

  @override
  String get systemWidePopupAlert => 'Системное всплывающее предупреждение';

  @override
  String get overlayPermissionRequired => 'Требуется разрешение на наложение';

  @override
  String get enabled => 'Включено';

  @override
  String get disabled => 'Отключено';

  @override
  String get showAppNamesBelowIcons =>
      'Показывать названия приложений под значками';

  @override
  String get dataUsage => 'Использование данных';

  @override
  String get networkIndicator => 'Индикатор сети';

  @override
  String get homeButtonFix => 'Исправление кнопки «Домой» (Google TV)';

  @override
  String get startOnBoot => 'Запускать при включении (Google TV / Fire TV)';

  @override
  String get appLanguage => 'Язык';

  @override
  String get systemDefault => 'Системный по умолчанию';

  @override
  String get english => 'Английский';

  @override
  String get spanish => 'Испанский';

  @override
  String get ukrainian => 'Украинский';

  @override
  String get chinese => 'Китайский';

  @override
  String get french => 'Французский';

  @override
  String get german => 'Немецкий';

  @override
  String get japanese => 'Японский';

  @override
  String get portuguese => 'Португальский';

  @override
  String get russian => 'Русский';

  @override
  String get italian => 'Итальянский';

  @override
  String get hindi => 'Хинди';

  @override
  String get korean => 'Корейский';

  @override
  String get arabic => 'Арабский';

  @override
  String get turkish => 'Турецкий';

  @override
  String get slovenian => 'Словенский';

  @override
  String get hebrew => 'Иврит';

  @override
  String get hidePersistentNotifications => 'Скрыть постоянные уведомления';

  @override
  String get blockedNotificationApps => 'Заблокированные приложения';

  @override
  String get blockAppNotifications => 'Блокировать уведомления';

  @override
  String get unblockAppNotifications => 'Разблокировать уведомления';

  @override
  String get noBlockedApps => 'Нет заблокированных приложений';

  @override
  String get persistentNotification => 'Постоянное';

  @override
  String get unblockAll => 'Разблокировать все';

  @override
  String get weather => 'Погода';

  @override
  String get showWeatherWarnings =>
      'Показывать предупреждения о погоде и дожде';

  @override
  String get temperatureUnit => 'Единица температуры';

  @override
  String get celsius => 'Цельсий (°C)';

  @override
  String get fahrenheit => 'Фаренгейт (°F)';

  @override
  String get breezyWeatherSetupHint =>
      'Установите Breezy Weather и включите \'Локальный обмен данными\' / \'Gadgetbridge\' в его настройках для отображения погоды и предупреждений.';

  @override
  String get displayAndScreensaver => 'Экран и заставка';

  @override
  String get notifications => 'Уведомления';

  @override
  String get continueWatchingDescription =>
      'Показывать недавно просмотренные фильмы и передачи на главном экране';

  @override
  String get requestPermission => 'Запросить разрешение';

  @override
  String get dismiss => 'Закрыть';

  @override
  String get openApp => 'Открыть';

  @override
  String get noBlockedAppsDesc =>
      'Всем приложениям в данный момент разрешено показывать уведомления';

  @override
  String get notificationsAllowed => 'Уведомления разрешены';

  @override
  String get notificationsBlocked => 'Уведомления заблокированы';

  @override
  String get dpadDismissHint => 'Влево: Закрыть • OK: Параметры';

  @override
  String get dpadOptionsHint => 'OK: Параметры';

  @override
  String get autoAddNewApps =>
      'Добавлять новые установленные приложения в лаунчер';

  @override
  String get whatsNew => 'Что нового';

  @override
  String get supportUs => 'Поддержать нас';

  @override
  String get gotIt => 'Понятно';

  @override
  String get chineseTraditional => 'Китайский (традиционный)';

  @override
  String get clockSize => 'Размер часов';

  @override
  String get addToFavorites => 'Добавить в избранное';

  @override
  String get removeFromFavorites => 'Удалить из избранного';

  @override
  String get setCustomBanner => 'Задать свой баннер';

  @override
  String get clearCustomBanner => 'Убрать свой баннер';

  @override
  String setBannerError(String error) {
    return 'Не удалось задать баннер: $error';
  }

  @override
  String clearBannerError(String error) {
    return 'Не удалось убрать баннер: $error';
  }

  @override
  String get grantUsagePermission => 'Разрешить доступ к статистике';

  @override
  String get daily => 'Ежедневно';

  @override
  String get weekly => 'Еженедельно';

  @override
  String get monthly => 'Ежемесячно';

  @override
  String get optionDefault => 'По умолчанию';

  @override
  String get styleMinimal => 'Минимализм';

  @override
  String get stylePremium => 'Премиум';

  @override
  String get styleGlow => 'Свечение';

  @override
  String get styleSquircle => 'Суперэллипс';

  @override
  String get styleClassic => 'Классика';

  @override
  String get styleCapsule => 'Капсула';

  @override
  String get styleBold => 'Жирный';

  @override
  String get styleRetro => 'Ретро';

  @override
  String get styleElegant => 'Элегантный';

  @override
  String get styleNeon => 'Неон';

  @override
  String get stylePixel => 'Пиксель';

  @override
  String get styleDigital => 'Цифровой';

  @override
  String get clockMinimalDescription => 'Тонкий элегантный шрифт';

  @override
  String get clockBoldDescription => 'Толстый, хорошо заметный шрифт';

  @override
  String get clockRetroDescription => 'Моноширинный, в стиле ретро-терминала';

  @override
  String get clockElegantDescription => 'Классический шрифт с засечками';

  @override
  String get clockNeonDescription => 'Сверхтонкий светящийся стиль';

  @override
  String get clockPixelDescription => 'Жирный моноширинный, в духе аркад';

  @override
  String get clockDigitalDescription => 'Чёткий моноширинный дисплей';

  @override
  String get clearAll => 'Очистить всё';

  @override
  String get allCaughtUp => 'Новых уведомлений нет!';

  @override
  String get noInputs => 'Входы не обнаружены';

  @override
  String get sectionsReorderHint =>
      'Выберите с помощью ◄ / ►, затем перемещайте с помощью ▲ / ▼';

  @override
  String get noApplicationsFound => 'Приложения не найдены';

  @override
  String get lastUsed => 'Последнее использование';

  @override
  String get customName => 'Своё название';

  @override
  String get customOption => 'Своё...';

  @override
  String homeButtonFixHint(String setting) {
    return 'Если у вас Google TV, включите «$setting», чтобы кнопка «Домой» открывала этот лаунчер.';
  }

  @override
  String get selectedAccent => 'Выбранный цвет';

  @override
  String hideAllFrom(String name) {
    return 'Скрыть всё из $name';
  }

  @override
  String get playResume => 'Смотреть / Продолжить';

  @override
  String get cardSize => 'Размер карточек';

  @override
  String get maximumItems => 'Максимум элементов';

  @override
  String get hideNearlyFinished => 'Скрывать почти досмотренное';

  @override
  String get playbackProgressBar => 'Полоса прогресса';

  @override
  String get playbackPercentage => 'Процент просмотра';

  @override
  String get episodeDetails => 'Сведения о серии и видео';

  @override
  String get continueWatchingApps => 'Приложения в «Продолжить просмотр»';

  @override
  String blockedCount(int count) {
    return 'Заблокировано: $count';
  }

  @override
  String get manage => 'Настроить';

  @override
  String get restoreHiddenPrograms => 'Вернуть скрытые программы';

  @override
  String hiddenCount(int count) {
    return 'Скрыто: $count';
  }

  @override
  String get hiddenProgramsRestored => 'Все скрытые программы возвращены';

  @override
  String get unlimited => 'Без ограничений';

  @override
  String itemsCount(int count) {
    return 'Элементов: $count';
  }

  @override
  String get off => 'Выкл.';

  @override
  String get watchNextAccess => 'Доступ к Watch Next';

  @override
  String maxItemsDescription(int count) {
    return 'Показывать недавних элементов, не более: $count';
  }

  @override
  String get unlimitedDescription => 'Показывать все доступные элементы';

  @override
  String hideThresholdDescription(int percent) {
    return 'Скрывать просмотренное более чем на $percent%';
  }

  @override
  String get hideThresholdOffDescription =>
      'Показывать все элементы независимо от прогресса';

  @override
  String get blockedFromContinueWatching =>
      'Заблокировано в «Продолжить просмотр»';

  @override
  String get allAppsAllowedDescription =>
      'Все поддерживаемые приложения могут показывать элементы в «Продолжить просмотр».';

  @override
  String get unblock => 'Разблокировать';

  @override
  String get activeAppsDescription =>
      'Приложения, которые сейчас добавляют элементы в «Продолжить просмотр» на главном экране';

  @override
  String get noActiveApps =>
      'Сейчас ни одно приложение не добавляет элементы в «Продолжить просмотр». Они появятся здесь, когда их добавят поддерживаемые приложения.';

  @override
  String get allInstalledApps => 'Все установленные приложения';

  @override
  String get allInstalledAppsDescription =>
      'Выключите приложение, чтобы оно не добавляло элементы в «Продолжить просмотр»';

  @override
  String get blocked => 'Заблокировано';

  @override
  String get allowed => 'Разрешено';

  @override
  String deleteSectionTitle(String name) {
    return 'Удалить «$name»?';
  }

  @override
  String get deleteSectionDescription =>
      'Раздел исчезнет с главного экрана. Приложения останутся установленными.';

  @override
  String emptySectionHint(String action) {
    return 'Удерживайте OK на приложении и выберите «$action», чтобы добавить его сюда.';
  }

  @override
  String get colorPurple => 'Фиолетовый';

  @override
  String get colorTeal => 'Бирюзовый';

  @override
  String get colorBlue => 'Синий';

  @override
  String get colorOrange => 'Оранжевый';

  @override
  String get colorPink => 'Розовый';

  @override
  String get colorGreen => 'Зелёный';

  @override
  String get colorWhite => 'Белый';

  @override
  String get colorYellow => 'Жёлтый';

  @override
  String get colorRed => 'Красный';

  @override
  String get colorCyan => 'Голубой';

  @override
  String get colorIndigo => 'Индиго';

  @override
  String get colorLime => 'Лайм';

  @override
  String get colorAmber => 'Янтарный';

  @override
  String get colorRose => 'Розово-красный';

  @override
  String get colorIceBlue => 'Ледяной синий';
}
