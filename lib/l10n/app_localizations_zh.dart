// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get aboutFlauncher => '关于 LTvLauncher';

  @override
  String get addCategory => '添加类别';

  @override
  String get addSection => '添加分区';

  @override
  String get alphabetical => '按字母顺序';

  @override
  String get appCardHighlightAnimation => '应用卡片高亮动画';

  @override
  String get appInfo => '应用信息';

  @override
  String get appKeyClick => '按键提示音';

  @override
  String get applications => '应用';

  @override
  String get autoHideAppBar => '自动隐藏状态栏';

  @override
  String get backButtonAction => '返回键行为';

  @override
  String get category => '类别';

  @override
  String get categories => '类别';

  @override
  String get columnCount => '列数';

  @override
  String get date => '日期';

  @override
  String get dateAndTimeFormat => '日期和时间格式';

  @override
  String get delete => '删除';

  @override
  String get dialogOptionBackButtonActionDoNothing => '无操作';

  @override
  String get dialogOptionBackButtonActionShowScreensaver => '显示屏保';

  @override
  String get dialogOptionBackButtonActionShowClock => '显示时钟';

  @override
  String get dialogTextNoFileExplorer => '请安装文件管理器以选择图片。';

  @override
  String disambiguateCategoryTitle(String title) {
    return '$title（类别）';
  }

  @override
  String get gradient => '渐变';

  @override
  String get favoriteApps => '收藏应用';

  @override
  String get grid => '网格';

  @override
  String get height => '高度';

  @override
  String get hide => '隐藏';

  @override
  String get hiddenApplications => '已隐藏应用';

  @override
  String get launcherSections => '分区';

  @override
  String get layout => '布局';

  @override
  String get loading => '加载中';

  @override
  String get manual => '手动';

  @override
  String get modifySection => '修改分区';

  @override
  String get mustNotBeEmpty => '不能为空';

  @override
  String get name => '名称';

  @override
  String get newSection => '新建分区';

  @override
  String get nonTvApplications => '非电视应用';

  @override
  String get open => '打开';

  @override
  String get picture => '图片';

  @override
  String removeFrom(String name) {
    return '从$name中移除';
  }

  @override
  String get renameCategory => '重命名类别';

  @override
  String get reorder => '重新排序';

  @override
  String get row => '行';

  @override
  String get rowHeight => '行高';

  @override
  String get save => '保存';

  @override
  String get spacer => '间隔';

  @override
  String get statusBar => '状态栏';

  @override
  String get settings => '设置';

  @override
  String get show => '显示';

  @override
  String get showCategoryTitles => '显示类别标题';

  @override
  String get showCategoryAppCount => '在类别中显示应用数量';

  @override
  String get themes => '主题';

  @override
  String get hideHighlightOutlineOnHomescreen => '在主屏幕隐藏高亮边框';

  @override
  String get appSelectorTransitionAnimation => '应用选择器转场动画';

  @override
  String get sort => '排序';

  @override
  String get systemSettings => '系统设置';

  @override
  String get textEmptyCategory => '此类别为空。';

  @override
  String get time => '时间';

  @override
  String get tvApplications => '电视应用';

  @override
  String get type => '类型';

  @override
  String get uninstall => '卸载';

  @override
  String get wallpaper => '壁纸';

  @override
  String get withEllipsisAddTo => '添加到…';

  @override
  String get timeBasedWallpaper => '按时间切换壁纸';

  @override
  String get pickDayWallpaper => '选择日间壁纸';

  @override
  String get pickNightWallpaper => '选择夜间壁纸';

  @override
  String get accessibility => '无障碍';

  @override
  String get defaultLauncherIsDefault => 'LTvLauncher 是默认桌面';

  @override
  String get defaultLauncherNotDefault => 'LTvLauncher 不是默认桌面';

  @override
  String get setAsDefaultLauncher => '设为默认桌面';

  @override
  String get defaultLauncherDescription =>
      '设为默认桌面后，按 Home 键将始终返回 LTvLauncher。电视开机也会直接进入 LTvLauncher。';

  @override
  String get inputs => '输入源';

  @override
  String get inputSources => '输入源';

  @override
  String get backupAndRestore => '备份与恢复';

  @override
  String get exportBackup => '导出备份';

  @override
  String get importBackup => '导入备份';

  @override
  String exportSuccess(String path) {
    return '备份已成功导出到 $path';
  }

  @override
  String get importSuccess => '备份导入成功';

  @override
  String get importConfirm => '确定要导入备份吗？这将会覆盖你当前的设置和布局。';

  @override
  String get noBackupFiles => '未找到备份文件';

  @override
  String importError(String error) {
    return '导入备份失败：$error';
  }

  @override
  String exportError(String error) {
    return '导出备份失败：$error';
  }

  @override
  String get shareBackup => '共享备份';

  @override
  String get notificationBell => '通知铃铛';

  @override
  String get autoHideNotificationBell => '自动隐藏通知铃铛';

  @override
  String get continueWatching => '继续观看';

  @override
  String get showContinueWatchingOnHome => '在主页显示「继续观看」';

  @override
  String get permissionDeniedContinueWatching => '显示「继续观看」需要权限';

  @override
  String get interface => '界面';

  @override
  String get system => '系统';

  @override
  String get accentColor => '强调色';

  @override
  String get miscellaneous => '其他';

  @override
  String get screensaverSettings => '屏保设置';

  @override
  String get screensaverClockStyle => '屏保时钟样式';

  @override
  String get screensaverAnimation => '屏幕保护动画';

  @override
  String get screensaverAnimationBounce => 'DVD 弹跳';

  @override
  String get screensaverAnimationBounceSubtitle => '经典 DVD 图标边缘碰撞变色弹跳';

  @override
  String get screensaverAnimationFade => '极简淡入淡出';

  @override
  String get screensaverAnimationFadeSubtitle => '在不同位置平滑淡出与淡入';

  @override
  String get screensaverAnimationScatter => '字符散开';

  @override
  String get screensaverAnimationScatterSubtitle => '趣味跳跃字符';

  @override
  String get dataUsagePeriod => '数据使用周期';

  @override
  String get notificationAccess => '通知访问权限';

  @override
  String get granted => '已授予';

  @override
  String get permissionRequired => '需要权限';

  @override
  String get systemWidePopupAlert => '全局弹窗提醒';

  @override
  String get overlayPermissionRequired => '需要悬浮窗权限';

  @override
  String get enabled => '已启用';

  @override
  String get disabled => '已禁用';

  @override
  String get showAppNamesBelowIcons => '在图标下方显示应用名称';

  @override
  String get dataUsage => '数据使用';

  @override
  String get networkIndicator => '网络指示器';

  @override
  String get homeButtonFix => 'Home 键修复（Google TV）';

  @override
  String get startOnBoot => '开机时启动 (Google TV / Fire TV)';

  @override
  String get appLanguage => '语言';

  @override
  String get systemDefault => '跟随系统';

  @override
  String get english => '英语';

  @override
  String get spanish => '西班牙语';

  @override
  String get ukrainian => '乌克兰语';

  @override
  String get chinese => '中文';

  @override
  String get french => '法语';

  @override
  String get german => '德语';

  @override
  String get japanese => '日语';

  @override
  String get portuguese => '葡萄牙语';

  @override
  String get russian => '俄语';

  @override
  String get italian => '意大利语';

  @override
  String get hindi => '印地语';

  @override
  String get korean => '韩语';

  @override
  String get arabic => '阿拉伯语';

  @override
  String get turkish => '土耳其语';

  @override
  String get slovenian => '斯洛文尼亚语';

  @override
  String get hebrew => '希伯来语';

  @override
  String get hidePersistentNotifications => '隐藏常驻通知';

  @override
  String get blockedNotificationApps => '已屏蔽的应用';

  @override
  String get blockAppNotifications => '屏蔽通知';

  @override
  String get unblockAppNotifications => '取消屏蔽通知';

  @override
  String get noBlockedApps => '暂无已屏蔽的应用';

  @override
  String get persistentNotification => '常驻';

  @override
  String get unblockAll => '全部取消屏蔽';

  @override
  String get weather => '天气';

  @override
  String get showWeatherWarnings => '显示降雨及天气预警';

  @override
  String get temperatureUnit => '温度单位';

  @override
  String get celsius => '摄氏度 (°C)';

  @override
  String get fahrenheit => '华氏度 (°F)';

  @override
  String get breezyWeatherSetupHint =>
      '安装 Breezy Weather 并在其设置中开启“本地数据共享”/“Gadgetbridge”以显示天气和降雨预警。';

  @override
  String get displayAndScreensaver => '显示与屏幕保护程序';

  @override
  String get notifications => '通知';

  @override
  String get continueWatchingDescription => '在主屏幕上显示支持的应用最近观看的电影和电视剧';

  @override
  String get requestPermission => '请求权限';

  @override
  String get dismiss => '关闭';

  @override
  String get openApp => '打开';

  @override
  String get noBlockedAppsDesc => '当前所有应用均允许显示通知';

  @override
  String get notificationsAllowed => '允许通知';

  @override
  String get notificationsBlocked => '已屏蔽通知';

  @override
  String get dpadDismissHint => '左键: 关闭 • 确定: 选项';

  @override
  String get dpadOptionsHint => '确定: 选项';

  @override
  String get autoAddNewApps => '将新安装的应用添加到启动器';

  @override
  String get whatsNew => '新功能';

  @override
  String get supportUs => '支持我们';

  @override
  String get gotIt => '知道了';

  @override
  String get chineseTraditional => '繁体中文';

  @override
  String get clockSize => '时钟大小';

  @override
  String get addToFavorites => '添加到收藏';

  @override
  String get removeFromFavorites => '从收藏中移除';

  @override
  String get setCustomBanner => '设置自定义横幅';

  @override
  String get clearCustomBanner => '清除自定义横幅';

  @override
  String setBannerError(String error) {
    return '无法设置横幅：$error';
  }

  @override
  String clearBannerError(String error) {
    return '无法清除横幅：$error';
  }

  @override
  String get grantUsagePermission => '授予使用情况权限';

  @override
  String get daily => '每日';

  @override
  String get weekly => '每周';

  @override
  String get monthly => '每月';

  @override
  String get optionDefault => '默认';

  @override
  String get styleMinimal => '极简';

  @override
  String get stylePremium => '高级';

  @override
  String get styleGlow => '发光';

  @override
  String get styleSquircle => '超椭圆';

  @override
  String get styleClassic => '经典';

  @override
  String get styleCapsule => '胶囊';

  @override
  String get styleBold => '粗体';

  @override
  String get styleRetro => '复古';

  @override
  String get styleElegant => '优雅';

  @override
  String get styleNeon => '霓虹';

  @override
  String get stylePixel => '像素';

  @override
  String get styleDigital => '数字';

  @override
  String get clockMinimalDescription => '纤细优雅的字体';

  @override
  String get clockBoldDescription => '粗大醒目的字体';

  @override
  String get clockRetroDescription => '等宽复古终端风格';

  @override
  String get clockElegantDescription => '经典衬线字体';

  @override
  String get clockNeonDescription => '极细发光风格';

  @override
  String get clockPixelDescription => '粗体等宽，街机风格';

  @override
  String get clockDigitalDescription => '简洁的等宽显示';

  @override
  String get clearAll => '全部清除';

  @override
  String get allCaughtUp => '没有新通知！';

  @override
  String get noInputs => '未检测到输入源';

  @override
  String get sectionsReorderHint => '用 ◄ / ► 选中，再用 ▲ / ▼ 调整顺序';

  @override
  String get noApplicationsFound => '未找到应用';

  @override
  String get lastUsed => '上次使用';

  @override
  String get customName => '自定义名称';

  @override
  String get customOption => '自定义…';

  @override
  String homeButtonFixHint(String setting) {
    return '如果您使用 Google TV，请启用“$setting”，让 Home 键打开此启动器。';
  }

  @override
  String get selectedAccent => '所选强调色';

  @override
  String hideAllFrom(String name) {
    return '隐藏 $name 的全部内容';
  }

  @override
  String get playResume => '播放 / 继续';

  @override
  String get cardSize => '卡片大小';

  @override
  String get maximumItems => '最大数量';

  @override
  String get hideNearlyFinished => '隐藏即将看完的内容';

  @override
  String get playbackProgressBar => '播放进度条';

  @override
  String get playbackPercentage => '播放百分比';

  @override
  String get episodeDetails => '剧集和视频详情';

  @override
  String get continueWatchingApps => '继续观看的应用';

  @override
  String blockedCount(int count) {
    return '已屏蔽 $count 个';
  }

  @override
  String get manage => '管理';

  @override
  String get restoreHiddenPrograms => '恢复隐藏的节目';

  @override
  String hiddenCount(int count) {
    return '已隐藏 $count 个';
  }

  @override
  String get hiddenProgramsRestored => '已恢复所有隐藏的节目';

  @override
  String get unlimited => '不限';

  @override
  String itemsCount(int count) {
    return '$count 项';
  }

  @override
  String get off => '关闭';

  @override
  String get watchNextAccess => 'Watch Next 访问权限';

  @override
  String maxItemsDescription(int count) {
    return '最多显示 $count 个最近项目';
  }

  @override
  String get unlimitedDescription => '显示所有可用项目';

  @override
  String hideThresholdDescription(int percent) {
    return '隐藏观看超过 $percent% 的项目';
  }

  @override
  String get hideThresholdOffDescription => '无论进度如何都显示所有项目';

  @override
  String get blockedFromContinueWatching => '已在继续观看中屏蔽';

  @override
  String get allAppsAllowedDescription => '所有受支持的应用都可以在继续观看中显示项目。';

  @override
  String get unblock => '取消屏蔽';

  @override
  String get activeAppsDescription => '当前在主屏幕上提供继续观看项目的应用';

  @override
  String get noActiveApps => '目前没有应用提供继续观看项目。受支持的应用添加项目后，会显示在这里。';

  @override
  String get allInstalledApps => '所有已安装的应用';

  @override
  String get allInstalledAppsDescription => '关闭后，该应用将无法向继续观看添加项目';

  @override
  String get blocked => '已屏蔽';

  @override
  String get allowed => '已允许';

  @override
  String deleteSectionTitle(String name) {
    return '删除“$name”？';
  }

  @override
  String get deleteSectionDescription => '该分区将从主屏幕移除，您的应用仍会保留。';

  @override
  String emptySectionHint(String action) {
    return '在应用上长按 OK，然后选择“$action”，即可添加到这里。';
  }

  @override
  String get colorPurple => '紫色';

  @override
  String get colorTeal => '蓝绿色';

  @override
  String get colorBlue => '蓝色';

  @override
  String get colorOrange => '橙色';

  @override
  String get colorPink => '粉色';

  @override
  String get colorGreen => '绿色';

  @override
  String get colorWhite => '白色';

  @override
  String get colorYellow => '黄色';

  @override
  String get colorRed => '红色';

  @override
  String get colorCyan => '青色';

  @override
  String get colorIndigo => '靛蓝色';

  @override
  String get colorLime => '青柠色';

  @override
  String get colorAmber => '琥珀色';

  @override
  String get colorRose => '玫瑰色';

  @override
  String get colorIceBlue => '冰蓝色';
}

/// The translations for Chinese, using the Han script (`zh_Hant`).
class AppLocalizationsZhHant extends AppLocalizationsZh {
  AppLocalizationsZhHant() : super('zh_Hant');

  @override
  String get aboutFlauncher => '關於 LTvLauncher';

  @override
  String get addCategory => '新增分類';

  @override
  String get addSection => '新增區段';

  @override
  String get alphabetical => '依字母順序';

  @override
  String get appCardHighlightAnimation => '應用程式卡片醒目提示動畫';

  @override
  String get appInfo => '應用程式資訊';

  @override
  String get appKeyClick => '按鍵音效';

  @override
  String get applications => '應用程式';

  @override
  String get autoHideAppBar => '自動隱藏狀態列';

  @override
  String get backButtonAction => '返回鍵動作';

  @override
  String get category => '分類';

  @override
  String get categories => '分類';

  @override
  String get columnCount => '欄數';

  @override
  String get date => '日期';

  @override
  String get dateAndTimeFormat => '日期與時間格式';

  @override
  String get delete => '刪除';

  @override
  String get dialogOptionBackButtonActionDoNothing => '不執行動作';

  @override
  String get dialogOptionBackButtonActionShowScreensaver => '顯示螢幕保護程式';

  @override
  String get dialogOptionBackButtonActionShowClock => '顯示時鐘';

  @override
  String get dialogTextNoFileExplorer => '請先安裝檔案管理員才能選擇圖片。';

  @override
  String disambiguateCategoryTitle(String title) {
    return '$title（分類）';
  }

  @override
  String get gradient => '漸層';

  @override
  String get favoriteApps => '我的最愛';

  @override
  String get grid => '網格';

  @override
  String get height => '高度';

  @override
  String get hide => '隱藏';

  @override
  String get hiddenApplications => '已隱藏的應用程式';

  @override
  String get launcherSections => '區段';

  @override
  String get layout => '版面配置';

  @override
  String get loading => '載入中';

  @override
  String get manual => '手動';

  @override
  String get modifySection => '修改區段';

  @override
  String get mustNotBeEmpty => '不可為空白';

  @override
  String get name => '名稱';

  @override
  String get newSection => '新區段';

  @override
  String get nonTvApplications => '非電視應用程式';

  @override
  String get open => '開啟';

  @override
  String get picture => '圖片';

  @override
  String removeFrom(String name) {
    return '從 $name 移除';
  }

  @override
  String get renameCategory => '重新命名分類';

  @override
  String get reorder => '重新排序';

  @override
  String get row => '列';

  @override
  String get rowHeight => '列高';

  @override
  String get save => '儲存';

  @override
  String get spacer => '間隔';

  @override
  String get statusBar => '狀態列';

  @override
  String get settings => '設定';

  @override
  String get show => '顯示';

  @override
  String get showCategoryTitles => '顯示分類標題';

  @override
  String get showCategoryAppCount => '顯示分類中的應用程式數量';

  @override
  String get themes => '佈景主題';

  @override
  String get hideHighlightOutlineOnHomescreen => '在主畫面隱藏選取外框';

  @override
  String get appSelectorTransitionAnimation => '應用程式選擇器轉場動畫';

  @override
  String get sort => '排序';

  @override
  String get systemSettings => '系統設定';

  @override
  String get textEmptyCategory => '此分類是空的。';

  @override
  String get time => '時間';

  @override
  String get tvApplications => '電視應用程式';

  @override
  String get type => '類型';

  @override
  String get uninstall => '解除安裝';

  @override
  String get wallpaper => '桌布';

  @override
  String get withEllipsisAddTo => '加入至…';

  @override
  String get timeBasedWallpaper => '依時間變換桌布';

  @override
  String get pickDayWallpaper => '選擇日間桌布';

  @override
  String get pickNightWallpaper => '選擇夜間桌布';

  @override
  String get accessibility => '無障礙';

  @override
  String get defaultLauncherIsDefault => 'LTvLauncher 已設為預設啟動器';

  @override
  String get defaultLauncherNotDefault => 'LTvLauncher 不是預設啟動器';

  @override
  String get setAsDefaultLauncher => '設為預設啟動器';

  @override
  String get defaultLauncherDescription =>
      '設為預設啟動器後，按下主畫面鍵一律會回到 LTvLauncher，電視開機時也會直接進入 LTvLauncher。';

  @override
  String get inputs => '輸入';

  @override
  String get inputSources => '輸入來源';

  @override
  String get backupAndRestore => '備份與還原';

  @override
  String get exportBackup => '匯出備份';

  @override
  String get importBackup => '匯入備份';

  @override
  String exportSuccess(String path) {
    return '備份已成功匯出至 $path';
  }

  @override
  String get importSuccess => '備份已成功匯入';

  @override
  String get importConfirm => '確定要匯入備份嗎？這會覆蓋你目前的設定與版面配置。';

  @override
  String get noBackupFiles => '找不到備份檔案';

  @override
  String importError(String error) {
    return '匯入備份失敗：$error';
  }

  @override
  String exportError(String error) {
    return '匯出備份失敗：$error';
  }

  @override
  String get shareBackup => '分享備份';

  @override
  String get notificationBell => '通知鈴鐺';

  @override
  String get autoHideNotificationBell => '自動隱藏通知鈴鐺';

  @override
  String get continueWatching => '繼續觀看';

  @override
  String get showContinueWatchingOnHome => '在主畫面顯示「繼續觀看」';

  @override
  String get permissionDeniedContinueWatching => '需要權限才能顯示「繼續觀看」';

  @override
  String get interface => '介面';

  @override
  String get system => '系統';

  @override
  String get accentColor => '強調色';

  @override
  String get miscellaneous => '其他';

  @override
  String get screensaverSettings => '螢幕保護程式設定';

  @override
  String get screensaverClockStyle => '螢幕保護程式時鐘樣式';

  @override
  String get screensaverAnimation => '螢幕保護程式動畫';

  @override
  String get screensaverAnimationBounce => 'DVD 彈跳';

  @override
  String get screensaverAnimationBounceSubtitle => '經典的 DVD 標誌漂浮彈跳，撞到邊緣時變換顏色';

  @override
  String get screensaverAnimationFade => '簡約淡入淡出';

  @override
  String get screensaverAnimationFadeSubtitle => '在新位置平順地淡出再淡入';

  @override
  String get screensaverAnimationScatter => '字元飛散';

  @override
  String get screensaverAnimationScatterSubtitle => '活潑彈跳的字元';

  @override
  String get dataUsagePeriod => '流量統計週期';

  @override
  String get notificationAccess => '通知存取權';

  @override
  String get granted => '已授權';

  @override
  String get permissionRequired => '需要權限';

  @override
  String get systemWidePopupAlert => '系統層級彈出提示';

  @override
  String get overlayPermissionRequired => '需要懸浮視窗權限';

  @override
  String get enabled => '已啟用';

  @override
  String get disabled => '已停用';

  @override
  String get showAppNamesBelowIcons => '在圖示下方顯示應用程式名稱';

  @override
  String get dataUsage => '流量用量';

  @override
  String get networkIndicator => '網路指示器';

  @override
  String get homeButtonFix => '主畫面鍵修正（Google TV）';

  @override
  String get startOnBoot => '開機時啟動（Google TV / Fire TV）';

  @override
  String get appLanguage => '語言';

  @override
  String get systemDefault => '系統預設';

  @override
  String get english => '英文';

  @override
  String get spanish => '西班牙文';

  @override
  String get ukrainian => '烏克蘭文';

  @override
  String get chinese => '簡體中文';

  @override
  String get french => '法文';

  @override
  String get german => '德文';

  @override
  String get japanese => '日文';

  @override
  String get portuguese => '葡萄牙文';

  @override
  String get russian => '俄文';

  @override
  String get italian => '義大利文';

  @override
  String get hindi => '印地文';

  @override
  String get korean => '韓文';

  @override
  String get arabic => '阿拉伯文';

  @override
  String get turkish => '土耳其文';

  @override
  String get slovenian => '斯洛維尼亞文';

  @override
  String get hebrew => '希伯來文';

  @override
  String get hidePersistentNotifications => '隱藏常駐通知';

  @override
  String get blockedNotificationApps => '已封鎖的應用程式';

  @override
  String get blockAppNotifications => '封鎖通知';

  @override
  String get unblockAppNotifications => '解除封鎖通知';

  @override
  String get noBlockedApps => '沒有已封鎖的應用程式';

  @override
  String get persistentNotification => '常駐';

  @override
  String get unblockAll => '全部解除封鎖';

  @override
  String get weather => '天氣';

  @override
  String get showWeatherWarnings => '顯示天氣與降雨警示';

  @override
  String get temperatureUnit => '溫度單位';

  @override
  String get celsius => '攝氏（°C）';

  @override
  String get fahrenheit => '華氏（°F）';

  @override
  String get breezyWeatherSetupHint =>
      '請安裝 Breezy Weather，並在其設定中啟用「本機資料分享」/「Gadgetbridge」，才能看到天氣與降雨警示。';

  @override
  String get displayAndScreensaver => '顯示與螢幕保護程式';

  @override
  String get notifications => '通知';

  @override
  String get continueWatchingDescription => '在主畫面顯示支援的應用程式最近觀看的電影和影集';

  @override
  String get requestPermission => '要求權限';

  @override
  String get dismiss => '關閉';

  @override
  String get openApp => '開啟';

  @override
  String get noBlockedAppsDesc => '目前所有應用程式都可以顯示通知';

  @override
  String get notificationsAllowed => '已允許通知';

  @override
  String get notificationsBlocked => '已封鎖通知';

  @override
  String get dpadDismissHint => '左鍵：關閉 • OK：選項';

  @override
  String get dpadOptionsHint => 'OK：選項';

  @override
  String get autoAddNewApps => '將新安裝的應用程式加入啟動器';

  @override
  String get whatsNew => '更新內容';

  @override
  String get supportUs => '支持我們';

  @override
  String get gotIt => '知道了';

  @override
  String get chineseTraditional => '繁體中文';

  @override
  String get clockSize => '時鐘大小';

  @override
  String get addToFavorites => '加入我的最愛';

  @override
  String get removeFromFavorites => '從我的最愛移除';

  @override
  String get setCustomBanner => '設定自訂橫幅';

  @override
  String get clearCustomBanner => '清除自訂橫幅';

  @override
  String setBannerError(String error) {
    return '無法設定橫幅：$error';
  }

  @override
  String clearBannerError(String error) {
    return '無法清除橫幅：$error';
  }

  @override
  String get grantUsagePermission => '授予使用情況權限';

  @override
  String get daily => '每日';

  @override
  String get weekly => '每週';

  @override
  String get monthly => '每月';

  @override
  String get optionDefault => '預設';

  @override
  String get styleMinimal => '極簡';

  @override
  String get stylePremium => '尊爵';

  @override
  String get styleGlow => '發光';

  @override
  String get styleSquircle => '超橢圓';

  @override
  String get styleClassic => '經典';

  @override
  String get styleCapsule => '膠囊';

  @override
  String get styleBold => '粗體';

  @override
  String get styleRetro => '復古';

  @override
  String get styleElegant => '優雅';

  @override
  String get styleNeon => '霓虹';

  @override
  String get stylePixel => '像素';

  @override
  String get styleDigital => '數位';

  @override
  String get clockMinimalDescription => '纖細優雅的字型';

  @override
  String get clockBoldDescription => '粗大醒目的字型';

  @override
  String get clockRetroDescription => '等寬復古終端機風格';

  @override
  String get clockElegantDescription => '經典襯線字型';

  @override
  String get clockNeonDescription => '極細發光風格';

  @override
  String get clockPixelDescription => '粗體等寬，街機風格';

  @override
  String get clockDigitalDescription => '簡潔的等寬顯示';

  @override
  String get clearAll => '全部清除';

  @override
  String get allCaughtUp => '沒有新通知！';

  @override
  String get noInputs => '未偵測到輸入來源';

  @override
  String get sectionsReorderHint => '用 ◄ / ► 選取，再用 ▲ / ▼ 調整順序';

  @override
  String get noApplicationsFound => '找不到應用程式';

  @override
  String get lastUsed => '上次使用';

  @override
  String get customName => '自訂名稱';

  @override
  String get customOption => '自訂…';

  @override
  String homeButtonFixHint(String setting) {
    return '如果您使用 Google TV，請啟用「$setting」，讓主畫面鍵開啟此啟動器。';
  }

  @override
  String get selectedAccent => '所選強調色';

  @override
  String hideAllFrom(String name) {
    return '隱藏 $name 的所有內容';
  }

  @override
  String get playResume => '播放 / 繼續';

  @override
  String get cardSize => '卡片大小';

  @override
  String get maximumItems => '數量上限';

  @override
  String get hideNearlyFinished => '隱藏即將看完的內容';

  @override
  String get playbackProgressBar => '播放進度列';

  @override
  String get playbackPercentage => '播放百分比';

  @override
  String get episodeDetails => '劇集與影片詳細資料';

  @override
  String get continueWatchingApps => '繼續觀看的應用程式';

  @override
  String blockedCount(int count) {
    return '已封鎖 $count 個';
  }

  @override
  String get manage => '管理';

  @override
  String get restoreHiddenPrograms => '還原隱藏的節目';

  @override
  String hiddenCount(int count) {
    return '已隱藏 $count 個';
  }

  @override
  String get hiddenProgramsRestored => '已還原所有隱藏的節目';

  @override
  String get unlimited => '無限制';

  @override
  String itemsCount(int count) {
    return '$count 項';
  }

  @override
  String get off => '關閉';

  @override
  String get watchNextAccess => 'Watch Next 存取權';

  @override
  String maxItemsDescription(int count) {
    return '最多顯示 $count 個最近項目';
  }

  @override
  String get unlimitedDescription => '顯示所有可用項目';

  @override
  String hideThresholdDescription(int percent) {
    return '隱藏觀看超過 $percent% 的項目';
  }

  @override
  String get hideThresholdOffDescription => '無論進度為何都顯示所有項目';

  @override
  String get blockedFromContinueWatching => '已在繼續觀看中封鎖';

  @override
  String get allAppsAllowedDescription => '所有支援的應用程式都可以在繼續觀看中顯示項目。';

  @override
  String get unblock => '解除封鎖';

  @override
  String get activeAppsDescription => '目前在主畫面上提供繼續觀看項目的應用程式';

  @override
  String get noActiveApps => '目前沒有應用程式提供繼續觀看項目。支援的應用程式新增項目後，會顯示在這裡。';

  @override
  String get allInstalledApps => '所有已安裝的應用程式';

  @override
  String get allInstalledAppsDescription => '關閉後，該應用程式將無法在繼續觀看中新增項目';

  @override
  String get blocked => '已封鎖';

  @override
  String get allowed => '已允許';

  @override
  String deleteSectionTitle(String name) {
    return '刪除「$name」？';
  }

  @override
  String get deleteSectionDescription => '此區段會從主畫面移除，您的應用程式仍會保留。';

  @override
  String emptySectionHint(String action) {
    return '在應用程式上長按 OK，然後選擇「$action」，即可加入這裡。';
  }

  @override
  String get colorPurple => '紫色';

  @override
  String get colorTeal => '藍綠色';

  @override
  String get colorBlue => '藍色';

  @override
  String get colorOrange => '橘色';

  @override
  String get colorPink => '粉紅色';

  @override
  String get colorGreen => '綠色';

  @override
  String get colorWhite => '白色';

  @override
  String get colorYellow => '黃色';

  @override
  String get colorRed => '紅色';

  @override
  String get colorCyan => '青色';

  @override
  String get colorIndigo => '靛藍色';

  @override
  String get colorLime => '萊姆色';

  @override
  String get colorAmber => '琥珀色';

  @override
  String get colorRose => '玫瑰色';

  @override
  String get colorIceBlue => '冰藍色';
}
