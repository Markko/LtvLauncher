// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get aboutFlauncher => 'LTvLauncherについて';

  @override
  String get addCategory => 'カテゴリを追加';

  @override
  String get addSection => 'セクションを追加';

  @override
  String get alphabetical => 'アルファベット順';

  @override
  String get appCardHighlightAnimation => 'アプリカードのハイライトアニメーション';

  @override
  String get appInfo => 'アプリ情報';

  @override
  String get appKeyClick => 'キー押下時のクリック音';

  @override
  String get applications => 'アプリケーション';

  @override
  String get autoHideAppBar => 'ステータスバーを自動非表示';

  @override
  String get backButtonAction => '戻るボタンの動作';

  @override
  String get category => 'カテゴリ';

  @override
  String get categories => 'カテゴリ';

  @override
  String get columnCount => '列数';

  @override
  String get date => '日付';

  @override
  String get dateAndTimeFormat => '日付と時刻の形式';

  @override
  String get delete => '削除';

  @override
  String get dialogOptionBackButtonActionDoNothing => '何もしない';

  @override
  String get dialogOptionBackButtonActionShowScreensaver => 'スクリーンセーバーを表示';

  @override
  String get dialogOptionBackButtonActionShowClock => '時計を表示';

  @override
  String get dialogTextNoFileExplorer => '画像を選択するにはファイルエクスプローラーをインストールしてください。';

  @override
  String disambiguateCategoryTitle(String title) {
    return '$title (カテゴリ)';
  }

  @override
  String get gradient => 'グラデーション';

  @override
  String get favoriteApps => 'お気に入りアプリ';

  @override
  String get grid => 'グリッド';

  @override
  String get height => '高さ';

  @override
  String get hide => '非表示';

  @override
  String get hiddenApplications => '非表示のアプリ';

  @override
  String get launcherSections => 'セクション';

  @override
  String get layout => 'レイアウト';

  @override
  String get loading => '読み込み中';

  @override
  String get manual => '手動';

  @override
  String get modifySection => 'セクションを変更';

  @override
  String get mustNotBeEmpty => '空にすることはできません';

  @override
  String get name => '名前';

  @override
  String get newSection => '新しいセクション';

  @override
  String get nonTvApplications => '非TVアプリ';

  @override
  String get open => '開く';

  @override
  String get picture => '画像';

  @override
  String removeFrom(String name) {
    return '$nameから削除';
  }

  @override
  String get renameCategory => 'カテゴリ名を変更';

  @override
  String get reorder => '並べ替え';

  @override
  String get row => '行';

  @override
  String get rowHeight => '行の高さ';

  @override
  String get save => '保存';

  @override
  String get spacer => 'スペーサー';

  @override
  String get statusBar => 'ステータスバー';

  @override
  String get settings => '設定';

  @override
  String get show => '表示';

  @override
  String get showCategoryTitles => 'カテゴリタイトルを表示';

  @override
  String get showCategoryAppCount => 'カテゴリ内のアプリ数を表示';

  @override
  String get themes => 'テーマ';

  @override
  String get hideHighlightOutlineOnHomescreen => 'ホーム画面でハイライトのアウトラインを非表示';

  @override
  String get appSelectorTransitionAnimation => 'アプリセレクターの遷移アニメーション';

  @override
  String get sort => '並べ替え';

  @override
  String get systemSettings => 'システム設定';

  @override
  String get textEmptyCategory => 'このカテゴリは空です。';

  @override
  String get time => '時刻';

  @override
  String get tvApplications => 'TVアプリ';

  @override
  String get type => '種類';

  @override
  String get uninstall => 'アンインストール';

  @override
  String get wallpaper => '壁紙';

  @override
  String get withEllipsisAddTo => '追加...';

  @override
  String get timeBasedWallpaper => '時間ベースの壁紙';

  @override
  String get pickDayWallpaper => '昼の壁紙を選択';

  @override
  String get pickNightWallpaper => '夜の壁紙を選択';

  @override
  String get accessibility => 'アクセシビリティ';

  @override
  String get defaultLauncherIsDefault => 'LTvLauncherはデフォルトのランチャーです';

  @override
  String get defaultLauncherNotDefault => 'LTvLauncherはデフォルトのランチャーではありません';

  @override
  String get setAsDefaultLauncher => 'デフォルトのランチャーに設定';

  @override
  String get defaultLauncherDescription =>
      'デフォルトのランチャーに設定すると、ホームボタンは常にLTvLauncherに戻ります。TVの起動時も直接LTvLauncherが起動します。';

  @override
  String get inputs => '入力';

  @override
  String get inputSources => '入力ソース';

  @override
  String get backupAndRestore => 'バックアップと復元';

  @override
  String get exportBackup => 'バックアップをエクスポート';

  @override
  String get importBackup => 'バックアップをインポート';

  @override
  String exportSuccess(String path) {
    return 'バックアップが$pathに正常にエクスポートされました';
  }

  @override
  String get importSuccess => 'バックアップが正常にインポートされました';

  @override
  String get importConfirm => 'バックアップをインポートしますか？現在の設定とレイアウトが上書きされます。';

  @override
  String get noBackupFiles => 'バックアップファイルが見つかりません';

  @override
  String importError(String error) {
    return 'バックアップのインポートに失敗しました: $error';
  }

  @override
  String exportError(String error) {
    return 'バックアップのエクスポートに失敗しました: $error';
  }

  @override
  String get shareBackup => 'バックアップを共有';

  @override
  String get notificationBell => '通知ベル';

  @override
  String get autoHideNotificationBell => '通知ベルを自動非表示';

  @override
  String get continueWatching => '続きを見る';

  @override
  String get showContinueWatchingOnHome => 'ホームに「続きを見る」を表示';

  @override
  String get permissionDeniedContinueWatching => '「続きを見る」を表示するには権限が必要です';

  @override
  String get interface => 'インターフェース';

  @override
  String get system => 'システム';

  @override
  String get accentColor => 'アクセントカラー';

  @override
  String get miscellaneous => 'その他';

  @override
  String get screensaverSettings => 'スクリーンセーバー設定';

  @override
  String get screensaverClockStyle => 'スクリーンセーバー時計スタイル';

  @override
  String get screensaverAnimation => 'スクリーンセーバーのアニメーション';

  @override
  String get screensaverAnimationBounce => 'DVDバウンス';

  @override
  String get screensaverAnimationBounceSubtitle => '壁に当たると色が変わるクラシックなDVDロゴバウンス';

  @override
  String get screensaverAnimationFade => 'ミニマルフェード';

  @override
  String get screensaverAnimationFadeSubtitle => '新しい位置へスムーズにフェードイン・フェードアウト';

  @override
  String get screensaverAnimationScatter => '文字スキャッター';

  @override
  String get screensaverAnimationScatterSubtitle => '文字が軽快に跳ね回る演出';

  @override
  String get dataUsagePeriod => 'データ使用期間';

  @override
  String get notificationAccess => '通知アクセス';

  @override
  String get granted => '許可済み';

  @override
  String get permissionRequired => '権限が必要です';

  @override
  String get systemWidePopupAlert => 'システム全体のポップアップアラート';

  @override
  String get overlayPermissionRequired => 'オーバーレイ権限が必要です';

  @override
  String get enabled => '有効';

  @override
  String get disabled => '無効';

  @override
  String get showAppNamesBelowIcons => 'アイコンの下にアプリ名を表示';

  @override
  String get dataUsage => 'データ使用量';

  @override
  String get networkIndicator => 'ネットワークインジケーター';

  @override
  String get homeButtonFix => 'ホームボタン修正 (Google TV)';

  @override
  String get startOnBoot => '起動時に開始 (Google TV / Fire TV)';

  @override
  String get appLanguage => '言語';

  @override
  String get systemDefault => 'システムのデフォルト';

  @override
  String get english => '英語';

  @override
  String get spanish => 'スペイン語';

  @override
  String get ukrainian => 'ウクライナ語';

  @override
  String get chinese => '中国語';

  @override
  String get french => 'フランス語';

  @override
  String get german => 'ドイツ語';

  @override
  String get japanese => '日本語';

  @override
  String get portuguese => 'ポルトガル語';

  @override
  String get russian => 'ロシア語';

  @override
  String get italian => 'イタリア語';

  @override
  String get hindi => 'ヒンディー語';

  @override
  String get korean => '韓国語';

  @override
  String get arabic => 'アラビア語';

  @override
  String get turkish => 'トルコ語';

  @override
  String get slovenian => 'スロベニア語';

  @override
  String get hebrew => 'ヘブライ語';

  @override
  String get hidePersistentNotifications => '常駐通知を非表示';

  @override
  String get blockedNotificationApps => 'ブロックされたアプリ';

  @override
  String get blockAppNotifications => '通知をブロック';

  @override
  String get unblockAppNotifications => '通知のブロックを解除';

  @override
  String get noBlockedApps => 'ブロックされたアプリはありません';

  @override
  String get persistentNotification => '常駐';

  @override
  String get unblockAll => 'すべてブロック解除';

  @override
  String get weather => '天気';

  @override
  String get showWeatherWarnings => '天気と雨の警告を表示';

  @override
  String get temperatureUnit => '温度単位';

  @override
  String get celsius => '摂氏 (°C)';

  @override
  String get fahrenheit => '華氏 (°F)';

  @override
  String get breezyWeatherSetupHint =>
      'Breezy Weather をインストールし、設定で「ローカルデータ共有」/「Gadgetbridge」を有効にすると、天気と雨の警告が表示されます。';

  @override
  String get displayAndScreensaver => 'ディスプレイとスクリーンセーバー';

  @override
  String get notifications => '通知';

  @override
  String get continueWatchingDescription => 'ホーム画面に最近再生した映画や番組を表示します';

  @override
  String get requestPermission => '権限をリクエスト';

  @override
  String get dismiss => '非表示';

  @override
  String get openApp => '開く';

  @override
  String get noBlockedAppsDesc => '現在、すべてのアプリで通知の表示が許可されています';

  @override
  String get notificationsAllowed => '通知を許可';

  @override
  String get notificationsBlocked => '通知をブロック';

  @override
  String get dpadDismissHint => '左: 非表示 • OK: オプション';

  @override
  String get dpadOptionsHint => 'OK: オプション';

  @override
  String get autoAddNewApps => '新しくインストールしたアプリをランチャーに追加';

  @override
  String get whatsNew => '新機能';

  @override
  String get supportUs => 'サポートする';

  @override
  String get gotIt => 'OK';

  @override
  String get chineseTraditional => '中国語（繁体字）';

  @override
  String get clockSize => '時計のサイズ';

  @override
  String get addToFavorites => 'お気に入りに追加';

  @override
  String get removeFromFavorites => 'お気に入りから削除';

  @override
  String get setCustomBanner => 'カスタムバナーを設定';

  @override
  String get clearCustomBanner => 'カスタムバナーを解除';

  @override
  String setBannerError(String error) {
    return 'バナーを設定できませんでした: $error';
  }

  @override
  String clearBannerError(String error) {
    return 'バナーを解除できませんでした: $error';
  }

  @override
  String get grantUsagePermission => '使用状況へのアクセスを許可';

  @override
  String get daily => '毎日';

  @override
  String get weekly => '毎週';

  @override
  String get monthly => '毎月';

  @override
  String get optionDefault => 'デフォルト';

  @override
  String get styleMinimal => 'ミニマル';

  @override
  String get stylePremium => 'プレミアム';

  @override
  String get styleGlow => 'グロー';

  @override
  String get styleSquircle => 'スクワークル';

  @override
  String get styleClassic => 'クラシック';

  @override
  String get styleCapsule => 'カプセル';

  @override
  String get styleBold => '太字';

  @override
  String get styleRetro => 'レトロ';

  @override
  String get styleElegant => 'エレガント';

  @override
  String get styleNeon => 'ネオン';

  @override
  String get stylePixel => 'ピクセル';

  @override
  String get styleDigital => 'デジタル';

  @override
  String get clockMinimalDescription => '細く上品なフォント';

  @override
  String get clockBoldDescription => '太く見やすいフォント';

  @override
  String get clockRetroDescription => '等幅のレトロ端末風';

  @override
  String get clockElegantDescription => 'クラシックなセリフ体';

  @override
  String get clockNeonDescription => '極細の光るスタイル';

  @override
  String get clockPixelDescription => '太字の等幅、アーケード風';

  @override
  String get clockDigitalDescription => 'すっきりした等幅表示';

  @override
  String get clearAll => 'すべて消去';

  @override
  String get allCaughtUp => '新しい通知はありません';

  @override
  String get noInputs => '入力が見つかりません';

  @override
  String get sectionsReorderHint => '◄ / ► で選択し、▲ / ▼ で並べ替え';

  @override
  String get noApplicationsFound => 'アプリケーションが見つかりません';

  @override
  String get lastUsed => '最終使用';

  @override
  String get customName => 'カスタム名';

  @override
  String get customOption => 'カスタム...';

  @override
  String homeButtonFixHint(String setting) {
    return 'Google TV をお使いの場合は、「$setting」を有効にすると、ホームボタンでこのランチャーが開きます。';
  }

  @override
  String get selectedAccent => '選択中のアクセント';

  @override
  String hideAllFrom(String name) {
    return '$name をすべて非表示';
  }

  @override
  String get playResume => '再生 / 再開';

  @override
  String get cardSize => 'カードサイズ';

  @override
  String get maximumItems => '最大表示数';

  @override
  String get hideNearlyFinished => 'ほぼ視聴済みを非表示';

  @override
  String get playbackProgressBar => '再生の進捗バー';

  @override
  String get playbackPercentage => '再生の割合';

  @override
  String get episodeDetails => 'エピソードと動画の詳細';

  @override
  String get continueWatchingApps => '「続きを見る」のアプリ';

  @override
  String blockedCount(int count) {
    return '$count 件ブロック中';
  }

  @override
  String get manage => '管理';

  @override
  String get restoreHiddenPrograms => '非表示の番組を元に戻す';

  @override
  String hiddenCount(int count) {
    return '$count 件非表示';
  }

  @override
  String get hiddenProgramsRestored => '非表示の番組をすべて元に戻しました';

  @override
  String get unlimited => '無制限';

  @override
  String itemsCount(int count) {
    return '$count 件';
  }

  @override
  String get off => 'オフ';

  @override
  String get watchNextAccess => 'Watch Next へのアクセス';

  @override
  String maxItemsDescription(int count) {
    return '最近の項目を最大 $count 件表示';
  }

  @override
  String get unlimitedDescription => '利用可能な項目をすべて表示';

  @override
  String hideThresholdDescription(int percent) {
    return '$percent% を超えて視聴した項目を非表示';
  }

  @override
  String get hideThresholdOffDescription => '進捗に関係なくすべての項目を表示';

  @override
  String get blockedFromContinueWatching => '「続きを見る」でブロック中';

  @override
  String get allAppsAllowedDescription => '対応しているすべてのアプリが「続きを見る」に項目を表示できます。';

  @override
  String get unblock => 'ブロック解除';

  @override
  String get activeAppsDescription => '現在ホーム画面の「続きを見る」に項目を提供しているアプリ';

  @override
  String get noActiveApps =>
      '現在「続きを見る」に項目を提供しているアプリはありません。対応アプリが項目を追加すると、ここに表示されます。';

  @override
  String get allInstalledApps => 'インストール済みのすべてのアプリ';

  @override
  String get allInstalledAppsDescription =>
      'オフにすると、そのアプリは「続きを見る」に項目を追加できなくなります';

  @override
  String get blocked => 'ブロック中';

  @override
  String get allowed => '許可';

  @override
  String deleteSectionTitle(String name) {
    return '「$name」を削除しますか？';
  }

  @override
  String get deleteSectionDescription =>
      'このセクションはホーム画面から削除されます。アプリはインストールされたままです。';

  @override
  String emptySectionHint(String action) {
    return 'アプリで OK を長押しし、「$action」を選ぶとここに追加できます。';
  }

  @override
  String get colorPurple => 'パープル';

  @override
  String get colorTeal => 'ティール';

  @override
  String get colorBlue => 'ブルー';

  @override
  String get colorOrange => 'オレンジ';

  @override
  String get colorPink => 'ピンク';

  @override
  String get colorGreen => 'グリーン';

  @override
  String get colorWhite => 'ホワイト';

  @override
  String get colorYellow => 'イエロー';

  @override
  String get colorRed => 'レッド';

  @override
  String get colorCyan => 'シアン';

  @override
  String get colorIndigo => 'インディゴ';

  @override
  String get colorLime => 'ライム';

  @override
  String get colorAmber => 'アンバー';

  @override
  String get colorRose => 'ローズ';

  @override
  String get colorIceBlue => 'アイスブルー';
}
