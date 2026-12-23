// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get aboutFlauncher => 'LTvLauncher 정보';

  @override
  String get addCategory => '카테고리 추가';

  @override
  String get addSection => '섹션 추가';

  @override
  String get alphabetical => '알파벳순';

  @override
  String get appCardHighlightAnimation => '앱 카드 하이라이트 애니메이션';

  @override
  String get appInfo => '앱 정보';

  @override
  String get appKeyClick => '키 누름 시 클릭 소리';

  @override
  String get applications => '애플리케이션';

  @override
  String get autoHideAppBar => '상태 표시줄 자동 숨기기';

  @override
  String get backButtonAction => '뒤로 버튼 동작';

  @override
  String get category => '카테고리';

  @override
  String get categories => '카테고리';

  @override
  String get columnCount => '열 수';

  @override
  String get date => '날짜';

  @override
  String get dateAndTimeFormat => '날짜 및 시간 형식';

  @override
  String get delete => '삭제';

  @override
  String get dialogOptionBackButtonActionDoNothing => '아무 작업 안 함';

  @override
  String get dialogOptionBackButtonActionShowScreensaver => '화면 보호기 표시';

  @override
  String get dialogOptionBackButtonActionShowClock => '시계 표시';

  @override
  String get dialogTextNoFileExplorer => '사진을 선택하려면 파일 탐색기를 설치하세요.';

  @override
  String disambiguateCategoryTitle(String title) {
    return '$title (카테고리)';
  }

  @override
  String get gradient => '그라데이션';

  @override
  String get favoriteApps => '즐겨찾는 앱';

  @override
  String get grid => '그리드';

  @override
  String get height => '높이';

  @override
  String get hide => '숨기기';

  @override
  String get hiddenApplications => '숨겨진 앱';

  @override
  String get launcherSections => '섹션';

  @override
  String get layout => '레이아웃';

  @override
  String get loading => '로딩 중';

  @override
  String get manual => '수동';

  @override
  String get modifySection => '섹션 수정';

  @override
  String get mustNotBeEmpty => '비워둘 수 없습니다';

  @override
  String get name => '이름';

  @override
  String get newSection => '새 섹션';

  @override
  String get nonTvApplications => '비 TV 앱';

  @override
  String get open => '열기';

  @override
  String get picture => '사진';

  @override
  String removeFrom(String name) {
    return '$name에서 제거';
  }

  @override
  String get renameCategory => '카테고리 이름 변경';

  @override
  String get reorder => '재정렬';

  @override
  String get row => '행';

  @override
  String get rowHeight => '행 높이';

  @override
  String get save => '저장';

  @override
  String get spacer => '간격';

  @override
  String get statusBar => '상태 표시줄';

  @override
  String get settings => '설정';

  @override
  String get show => '표시';

  @override
  String get showCategoryTitles => '카테고리 제목 표시';

  @override
  String get showCategoryAppCount => '카테고리의 앱 수 표시';

  @override
  String get themes => '테마';

  @override
  String get hideHighlightOutlineOnHomescreen => '홈 화면에서 하이라이트 윤곽선 숨기기';

  @override
  String get appSelectorTransitionAnimation => '앱 선택기 전환 애니메이션';

  @override
  String get sort => '정렬';

  @override
  String get systemSettings => '시스템 설정';

  @override
  String get textEmptyCategory => '이 카테고리는 비어 있습니다.';

  @override
  String get time => '시간';

  @override
  String get tvApplications => 'TV 앱';

  @override
  String get type => '유형';

  @override
  String get uninstall => '제거';

  @override
  String get wallpaper => '배경화면';

  @override
  String get withEllipsisAddTo => '추가...';

  @override
  String get timeBasedWallpaper => '시간 기반 배경화면';

  @override
  String get pickDayWallpaper => '주간 배경화면 선택';

  @override
  String get pickNightWallpaper => '야간 배경화면 선택';

  @override
  String get accessibility => '접근성';

  @override
  String get defaultLauncherIsDefault => 'LTvLauncher가 기본 런처입니다';

  @override
  String get defaultLauncherNotDefault => 'LTvLauncher가 기본 런처가 아닙니다';

  @override
  String get setAsDefaultLauncher => '기본 런처로 설정';

  @override
  String get defaultLauncherDescription =>
      '기본 런처로 설정하면 홈 버튼은 항상 LTvLauncher로 돌아갑니다. TV도 직접 LTvLauncher로 부팅됩니다.';

  @override
  String get inputs => '입력';

  @override
  String get inputSources => '입력 소스';

  @override
  String get backupAndRestore => '백업 및 복원';

  @override
  String get exportBackup => '백업 내보내기';

  @override
  String get importBackup => '백업 가져오기';

  @override
  String exportSuccess(String path) {
    return '백업이 $path로 성공적으로 내보내졌습니다';
  }

  @override
  String get importSuccess => '백업을 성공적으로 가져왔습니다';

  @override
  String get importConfirm => '백업을 가져오시겠습니까? 현재 설정 및 레이아웃을 덮어씁니다.';

  @override
  String get noBackupFiles => '백업 파일을 찾을 수 없습니다';

  @override
  String importError(String error) {
    return '백업 가져오기 실패: $error';
  }

  @override
  String exportError(String error) {
    return '백업 내보내기 실패: $error';
  }

  @override
  String get shareBackup => '백업 공유';

  @override
  String get notificationBell => '알림 벨';

  @override
  String get autoHideNotificationBell => '알림 벨 자동 숨기기';

  @override
  String get continueWatching => '계속 시청';

  @override
  String get showContinueWatchingOnHome => '홈에서 계속 시청 표시';

  @override
  String get permissionDeniedContinueWatching => '계속 시청을 표시하려면 권한이 필요합니다';

  @override
  String get interface => '인터페이스';

  @override
  String get system => '시스템';

  @override
  String get accentColor => '강조 색상';

  @override
  String get miscellaneous => '기타';

  @override
  String get screensaverSettings => '화면 보호기 설정';

  @override
  String get screensaverClockStyle => '화면 보호기 시계 스타일';

  @override
  String get screensaverAnimation => '화면 보호기 애니메이션';

  @override
  String get screensaverAnimationBounce => 'DVD 바운스';

  @override
  String get screensaverAnimationBounceSubtitle =>
      '벽에 부딪힐 때마다 색상이 바뀌는 클래식 DVD 로고 바운스';

  @override
  String get screensaverAnimationFade => '미니멀 페이드';

  @override
  String get screensaverAnimationFadeSubtitle => '새로운 위치에서 부드럽게 페이드 아웃/인';

  @override
  String get screensaverAnimationScatter => '글자 흩뿌리기';

  @override
  String get screensaverAnimationScatterSubtitle => '통통 튀는 재미있는 글자 애니메이션';

  @override
  String get dataUsagePeriod => '데이터 사용 기간';

  @override
  String get notificationAccess => '알림 액세스';

  @override
  String get granted => '부여됨';

  @override
  String get permissionRequired => '권한 필요';

  @override
  String get systemWidePopupAlert => '시스템 전체 팝업 알림';

  @override
  String get overlayPermissionRequired => '오버레이 권한 필요';

  @override
  String get enabled => '사용 설정됨';

  @override
  String get disabled => '사용 중지됨';

  @override
  String get showAppNamesBelowIcons => '아이콘 아래에 앱 이름 표시';

  @override
  String get dataUsage => '데이터 사용량';

  @override
  String get networkIndicator => '네트워크 표시기';

  @override
  String get homeButtonFix => '홈 버튼 수정 (Google TV)';

  @override
  String get startOnBoot => '부팅 시 시작 (Google TV / Fire TV)';

  @override
  String get appLanguage => '언어';

  @override
  String get systemDefault => '시스템 기본값';

  @override
  String get english => '영어';

  @override
  String get spanish => '스페인어';

  @override
  String get ukrainian => '우크라이나어';

  @override
  String get chinese => '중국어';

  @override
  String get french => '프랑스어';

  @override
  String get german => '독일어';

  @override
  String get japanese => '일본어';

  @override
  String get portuguese => '포르투갈어';

  @override
  String get russian => '러시아어';

  @override
  String get italian => '이탈리아어';

  @override
  String get hindi => '힌디어';

  @override
  String get korean => '한국어';

  @override
  String get arabic => '아랍어';

  @override
  String get turkish => '터키어';

  @override
  String get slovenian => '슬로베니아어';

  @override
  String get hebrew => '히브리어';

  @override
  String get hidePersistentNotifications => '고정 알림 숨기기';

  @override
  String get blockedNotificationApps => '차단된 앱';

  @override
  String get blockAppNotifications => '알림 차단';

  @override
  String get unblockAppNotifications => '알림 차단 해제';

  @override
  String get noBlockedApps => '차단된 앱이 없습니다';

  @override
  String get persistentNotification => '고정';

  @override
  String get unblockAll => '모두 차단 해제';

  @override
  String get weather => '날씨';

  @override
  String get showWeatherWarnings => '날씨 및 강우 경보 표시';

  @override
  String get temperatureUnit => '온도 단위';

  @override
  String get celsius => '섭씨 (°C)';

  @override
  String get fahrenheit => '화씨 (°F)';

  @override
  String get breezyWeatherSetupHint =>
      'Breezy Weather를 설치하고 설정에서 \'로컬 데이터 공유\' / \'Gadgetbridge\'를 활성화하면 날씨 및 강우 경보가 표시됩니다.';

  @override
  String get displayAndScreensaver => '디스플레이 및 화면 보호기';

  @override
  String get notifications => '알림';

  @override
  String get continueWatchingDescription => '홈 화면에 최근 시청한 영화 및 TV 프로그램 표시';

  @override
  String get requestPermission => '권한 요청';

  @override
  String get dismiss => '닫기';

  @override
  String get openApp => '열기';

  @override
  String get noBlockedAppsDesc => '현재 모든 애플리케이션의 알림 표시가 허용되어 있습니다';

  @override
  String get notificationsAllowed => '알림 허용됨';

  @override
  String get notificationsBlocked => '알림 차단됨';

  @override
  String get dpadDismissHint => '왼쪽: 닫기 • 확인: 옵션';

  @override
  String get dpadOptionsHint => '확인: 옵션';

  @override
  String get autoAddNewApps => '새로 설치된 앱을 런처에 추가';

  @override
  String get whatsNew => '새로운 기능';

  @override
  String get supportUs => '후원하기';

  @override
  String get gotIt => '확인';

  @override
  String get chineseTraditional => '중국어(번체)';

  @override
  String get clockSize => '시계 크기';

  @override
  String get addToFavorites => '즐겨찾기에 추가';

  @override
  String get removeFromFavorites => '즐겨찾기에서 제거';

  @override
  String get setCustomBanner => '사용자 지정 배너 설정';

  @override
  String get clearCustomBanner => '사용자 지정 배너 해제';

  @override
  String setBannerError(String error) {
    return '배너를 설정하지 못했습니다: $error';
  }

  @override
  String clearBannerError(String error) {
    return '배너를 해제하지 못했습니다: $error';
  }

  @override
  String get grantUsagePermission => '사용량 접근 권한 허용';

  @override
  String get daily => '매일';

  @override
  String get weekly => '매주';

  @override
  String get monthly => '매월';

  @override
  String get optionDefault => '기본값';

  @override
  String get styleMinimal => '미니멀';

  @override
  String get stylePremium => '프리미엄';

  @override
  String get styleGlow => '글로우';

  @override
  String get styleSquircle => '스퀴클';

  @override
  String get styleClassic => '클래식';

  @override
  String get styleCapsule => '캡슐';

  @override
  String get styleBold => '굵게';

  @override
  String get styleRetro => '레트로';

  @override
  String get styleElegant => '우아함';

  @override
  String get styleNeon => '네온';

  @override
  String get stylePixel => '픽셀';

  @override
  String get styleDigital => '디지털';

  @override
  String get clockMinimalDescription => '얇고 우아한 글꼴';

  @override
  String get clockBoldDescription => '굵고 잘 보이는 글꼴';

  @override
  String get clockRetroDescription => '고정폭, 레트로 터미널 스타일';

  @override
  String get clockElegantDescription => '클래식 세리프 글꼴';

  @override
  String get clockNeonDescription => '매우 얇고 빛나는 스타일';

  @override
  String get clockPixelDescription => '굵은 고정폭, 아케이드 느낌';

  @override
  String get clockDigitalDescription => '깔끔한 고정폭 표시';

  @override
  String get clearAll => '모두 지우기';

  @override
  String get allCaughtUp => '새 알림이 없습니다!';

  @override
  String get noInputs => '감지된 입력이 없습니다';

  @override
  String get sectionsReorderHint => '◄ / ►로 선택한 다음 ▲ / ▼로 순서 변경';

  @override
  String get noApplicationsFound => '애플리케이션을 찾을 수 없습니다';

  @override
  String get lastUsed => '마지막 사용';

  @override
  String get customName => '사용자 지정 이름';

  @override
  String get customOption => '사용자 지정...';

  @override
  String homeButtonFixHint(String setting) {
    return 'Google TV를 사용하는 경우 \"$setting\"을(를) 켜면 홈 버튼으로 이 런처가 열립니다.';
  }

  @override
  String get selectedAccent => '선택한 강조 색상';

  @override
  String hideAllFrom(String name) {
    return '$name의 항목 모두 숨기기';
  }

  @override
  String get playResume => '재생 / 이어보기';

  @override
  String get cardSize => '카드 크기';

  @override
  String get maximumItems => '최대 항목 수';

  @override
  String get hideNearlyFinished => '거의 다 본 항목 숨기기';

  @override
  String get playbackProgressBar => '재생 진행률 표시줄';

  @override
  String get playbackPercentage => '재생 비율';

  @override
  String get episodeDetails => '에피소드 및 동영상 정보';

  @override
  String get continueWatchingApps => '계속 시청 앱';

  @override
  String blockedCount(int count) {
    return '$count개 차단됨';
  }

  @override
  String get manage => '관리';

  @override
  String get restoreHiddenPrograms => '숨긴 프로그램 복원';

  @override
  String hiddenCount(int count) {
    return '$count개 숨김';
  }

  @override
  String get hiddenProgramsRestored => '숨긴 프로그램을 모두 복원했습니다';

  @override
  String get unlimited => '무제한';

  @override
  String itemsCount(int count) {
    return '$count개 항목';
  }

  @override
  String get off => '끔';

  @override
  String get watchNextAccess => 'Watch Next 액세스';

  @override
  String maxItemsDescription(int count) {
    return '최근 항목을 최대 $count개 표시';
  }

  @override
  String get unlimitedDescription => '사용 가능한 모든 항목 표시';

  @override
  String hideThresholdDescription(int percent) {
    return '$percent% 넘게 시청한 항목 숨기기';
  }

  @override
  String get hideThresholdOffDescription => '진행률과 관계없이 모든 항목 표시';

  @override
  String get blockedFromContinueWatching => '계속 시청에서 차단됨';

  @override
  String get allAppsAllowedDescription => '지원되는 모든 앱이 계속 시청에 항목을 표시할 수 있습니다.';

  @override
  String get unblock => '차단 해제';

  @override
  String get activeAppsDescription => '현재 홈 화면의 계속 시청에 항목을 제공하는 앱';

  @override
  String get noActiveApps =>
      '현재 계속 시청 항목을 제공하는 앱이 없습니다. 지원되는 앱이 항목을 추가하면 여기에 표시됩니다.';

  @override
  String get allInstalledApps => '설치된 모든 앱';

  @override
  String get allInstalledAppsDescription => '끄면 해당 앱이 계속 시청에 항목을 추가할 수 없습니다';

  @override
  String get blocked => '차단됨';

  @override
  String get allowed => '허용됨';

  @override
  String deleteSectionTitle(String name) {
    return '\"$name\"을(를) 삭제할까요?';
  }

  @override
  String get deleteSectionDescription => '섹션이 홈 화면에서 제거됩니다. 앱은 설치된 상태로 유지됩니다.';

  @override
  String emptySectionHint(String action) {
    return '앱에서 OK를 길게 누르고 \"$action\"을(를) 선택하면 여기에 추가됩니다.';
  }

  @override
  String get colorPurple => '보라색';

  @override
  String get colorTeal => '청록색';

  @override
  String get colorBlue => '파란색';

  @override
  String get colorOrange => '주황색';

  @override
  String get colorPink => '분홍색';

  @override
  String get colorGreen => '초록색';

  @override
  String get colorWhite => '흰색';

  @override
  String get colorYellow => '노란색';

  @override
  String get colorRed => '빨간색';

  @override
  String get colorCyan => '시안';

  @override
  String get colorIndigo => '남색';

  @override
  String get colorLime => '라임색';

  @override
  String get colorAmber => '호박색';

  @override
  String get colorRose => '장미색';

  @override
  String get colorIceBlue => '아이스 블루';
}
