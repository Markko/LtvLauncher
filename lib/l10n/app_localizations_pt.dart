// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get aboutFlauncher => 'Sobre o LTvLauncher';

  @override
  String get addCategory => 'Adicionar categoria';

  @override
  String get addSection => 'Adicionar seção';

  @override
  String get alphabetical => 'Alfabético';

  @override
  String get appCardHighlightAnimation =>
      'Animação de destaque do cartão do app';

  @override
  String get appInfo => 'Informações do app';

  @override
  String get appKeyClick => 'Som de clique ao pressionar tecla';

  @override
  String get applications => 'Aplicativos';

  @override
  String get autoHideAppBar => 'Ocultar barra de status automaticamente';

  @override
  String get backButtonAction => 'Ação do botão voltar';

  @override
  String get category => 'Categoria';

  @override
  String get categories => 'Categorias';

  @override
  String get columnCount => 'Contagem de colunas';

  @override
  String get date => 'Data';

  @override
  String get dateAndTimeFormat => 'Formato de data e hora';

  @override
  String get delete => 'Excluir';

  @override
  String get dialogOptionBackButtonActionDoNothing => 'Não fazer nada';

  @override
  String get dialogOptionBackButtonActionShowScreensaver =>
      'Mostrar protetor de tela';

  @override
  String get dialogOptionBackButtonActionShowClock => 'Mostrar relógio';

  @override
  String get dialogTextNoFileExplorer =>
      'Por favor, instale um explorador de arquivos para escolher uma imagem.';

  @override
  String disambiguateCategoryTitle(String title) {
    return '$title (Categoria)';
  }

  @override
  String get gradient => 'Gradiente';

  @override
  String get favoriteApps => 'Apps favoritos';

  @override
  String get grid => 'Grade';

  @override
  String get height => 'Altura';

  @override
  String get hide => 'Ocultar';

  @override
  String get hiddenApplications => 'Apps ocultos';

  @override
  String get launcherSections => 'Seções';

  @override
  String get layout => 'Layout';

  @override
  String get loading => 'Carregando';

  @override
  String get manual => 'Manual';

  @override
  String get modifySection => 'Modificar seção';

  @override
  String get mustNotBeEmpty => 'Não pode estar vazio';

  @override
  String get name => 'Nome';

  @override
  String get newSection => 'Nova seção';

  @override
  String get nonTvApplications => 'Apps não-TV';

  @override
  String get open => 'Abrir';

  @override
  String get picture => 'Imagem';

  @override
  String removeFrom(String name) {
    return 'Remover de $name';
  }

  @override
  String get renameCategory => 'Renomear categoria';

  @override
  String get reorder => 'Reordenar';

  @override
  String get row => 'Linha';

  @override
  String get rowHeight => 'Altura da linha';

  @override
  String get save => 'Salvar';

  @override
  String get spacer => 'Espaçador';

  @override
  String get statusBar => 'Barra de status';

  @override
  String get settings => 'Configurações';

  @override
  String get show => 'Mostrar';

  @override
  String get showCategoryTitles => 'Mostrar títulos das categorias';

  @override
  String get showCategoryAppCount => 'Mostrar contagem de apps nas categorias';

  @override
  String get themes => 'Temas';

  @override
  String get hideHighlightOutlineOnHomescreen =>
      'Ocultar contorno de destaque na tela inicial';

  @override
  String get appSelectorTransitionAnimation =>
      'Animação de transição do seletor de apps';

  @override
  String get sort => 'Ordenar';

  @override
  String get systemSettings => 'Configurações do sistema';

  @override
  String get textEmptyCategory => 'Esta categoria está vazia.';

  @override
  String get time => 'Hora';

  @override
  String get tvApplications => 'Apps de TV';

  @override
  String get type => 'Tipo';

  @override
  String get uninstall => 'Desinstalar';

  @override
  String get wallpaper => 'Papel de parede';

  @override
  String get withEllipsisAddTo => 'Adicionar a...';

  @override
  String get timeBasedWallpaper => 'Papel de parede baseado no tempo';

  @override
  String get pickDayWallpaper => 'Escolher papel de parede diurno';

  @override
  String get pickNightWallpaper => 'Escolher papel de parede noturno';

  @override
  String get accessibility => 'Acessibilidade';

  @override
  String get defaultLauncherIsDefault => 'LTvLauncher é o launcher padrão';

  @override
  String get defaultLauncherNotDefault => 'LTvLauncher não é o launcher padrão';

  @override
  String get setAsDefaultLauncher => 'Definir como launcher padrão';

  @override
  String get defaultLauncherDescription =>
      'Quando definido como launcher padrão, o botão Home sempre retornará ao LTvLauncher. A TV também iniciará diretamente no LTvLauncher.';

  @override
  String get inputs => 'Entradas';

  @override
  String get inputSources => 'Fontes de entrada';

  @override
  String get backupAndRestore => 'Backup e Restauração';

  @override
  String get exportBackup => 'Exportar Backup';

  @override
  String get importBackup => 'Importar Backup';

  @override
  String exportSuccess(String path) {
    return 'Backup exportado com sucesso para $path';
  }

  @override
  String get importSuccess => 'Backup importado com sucesso';

  @override
  String get importConfirm =>
      'Tem certeza de que deseja importar o backup? Isso substituirá suas configurações e layout atuais.';

  @override
  String get noBackupFiles => 'Nenhum arquivo de backup encontrado';

  @override
  String importError(String error) {
    return 'Falha ao importar backup: $error';
  }

  @override
  String exportError(String error) {
    return 'Falha ao exportar backup: $error';
  }

  @override
  String get shareBackup => 'Compartilhar Backup';

  @override
  String get notificationBell => 'Sino de Notificação';

  @override
  String get autoHideNotificationBell =>
      'Ocultar Sino de Notificação automaticamente';

  @override
  String get continueWatching => 'Continuar assistindo';

  @override
  String get showContinueWatchingOnHome =>
      'Mostrar Continuar assistindo na tela inicial';

  @override
  String get permissionDeniedContinueWatching =>
      'Permissão necessária para mostrar Continuar assistindo';

  @override
  String get interface => 'Interface';

  @override
  String get system => 'Sistema';

  @override
  String get accentColor => 'Cor de destaque';

  @override
  String get miscellaneous => 'Diversos';

  @override
  String get screensaverSettings => 'Configurações do protetor de tela';

  @override
  String get screensaverClockStyle => 'Estilo de relógio do protetor de tela';

  @override
  String get screensaverAnimation => 'Animação do protetor de tela';

  @override
  String get screensaverAnimationBounce => 'Salto DVD';

  @override
  String get screensaverAnimationBounceSubtitle =>
      'Salto clássico de logo DVD com mudança de cor nas bordas';

  @override
  String get screensaverAnimationFade => 'Esmaecimento sutil';

  @override
  String get screensaverAnimationFadeSubtitle =>
      'Esmaecimento suave em novas posições';

  @override
  String get screensaverAnimationScatter => 'Dispersão de caracteres';

  @override
  String get screensaverAnimationScatterSubtitle =>
      'Caracteres saltitantes divertidos';

  @override
  String get dataUsagePeriod => 'Período de uso de dados';

  @override
  String get notificationAccess => 'Acesso a notificações';

  @override
  String get granted => 'Concedido';

  @override
  String get permissionRequired => 'Permissão Necessária';

  @override
  String get systemWidePopupAlert => 'Alerta pop-up de todo o sistema';

  @override
  String get overlayPermissionRequired =>
      'Permissão de sobreposição necessária';

  @override
  String get enabled => 'Ativado';

  @override
  String get disabled => 'Desativado';

  @override
  String get showAppNamesBelowIcons =>
      'Mostrar nomes dos apps abaixo dos ícones';

  @override
  String get dataUsage => 'Uso de dados';

  @override
  String get networkIndicator => 'Indicador de rede';

  @override
  String get homeButtonFix => 'Correção do botão Home (Google TV)';

  @override
  String get startOnBoot => 'Iniciar ao ligar (Google TV / Fire TV)';

  @override
  String get appLanguage => 'Idioma';

  @override
  String get systemDefault => 'Padrão do sistema';

  @override
  String get english => 'Inglês';

  @override
  String get spanish => 'Espanhol';

  @override
  String get ukrainian => 'Ucraniano';

  @override
  String get chinese => 'Chinês';

  @override
  String get french => 'Francês';

  @override
  String get german => 'Alemão';

  @override
  String get japanese => 'Japonês';

  @override
  String get portuguese => 'Português';

  @override
  String get russian => 'Russo';

  @override
  String get italian => 'Italiano';

  @override
  String get hindi => 'Hindi';

  @override
  String get korean => 'Coreano';

  @override
  String get arabic => 'Árabe';

  @override
  String get turkish => 'Turco';

  @override
  String get slovenian => 'Esloveno';

  @override
  String get hebrew => 'Hebraico';

  @override
  String get hidePersistentNotifications => 'Ocultar notificações persistentes';

  @override
  String get blockedNotificationApps => 'Aplicativos bloqueados';

  @override
  String get blockAppNotifications => 'Bloquear notificações';

  @override
  String get unblockAppNotifications => 'Desbloquear notificações';

  @override
  String get noBlockedApps => 'Nenhum aplicativo bloqueado';

  @override
  String get persistentNotification => 'Persistente';

  @override
  String get unblockAll => 'Desbloquear tudo';

  @override
  String get weather => 'Clima';

  @override
  String get showWeatherWarnings => 'Mostrar alertas de chuva e clima';

  @override
  String get temperatureUnit => 'Unidade de temperatura';

  @override
  String get celsius => 'Celsius (°C)';

  @override
  String get fahrenheit => 'Fahrenheit (°F)';

  @override
  String get breezyWeatherSetupHint =>
      'Instale o Breezy Weather e ative o \'Compartilhamento local de dados\' / \'Gadgetbridge\' nas configurações para ver o clima e alertas de chuva.';

  @override
  String get displayAndScreensaver => 'Tela e protetor de tela';

  @override
  String get notifications => 'Notificações';

  @override
  String get continueWatchingDescription =>
      'Mostrar filmes e programas assistidos recentemente na tela inicial';

  @override
  String get requestPermission => 'Solicitar permissão';

  @override
  String get dismiss => 'Descartar';

  @override
  String get openApp => 'Abrir';

  @override
  String get noBlockedAppsDesc =>
      'Todos os aplicativos estão atualmente autorizados a exibir notificações';

  @override
  String get notificationsAllowed => 'Notificações permitidas';

  @override
  String get notificationsBlocked => 'Notificações bloqueadas';

  @override
  String get dpadDismissHint => 'Esquerda: Descartar • OK: Opções';

  @override
  String get dpadOptionsHint => 'OK: Opções';

  @override
  String get autoAddNewApps =>
      'Adicionar aplicativos recém-instalados ao launcher';

  @override
  String get whatsNew => 'Novidades';

  @override
  String get supportUs => 'Apoie-nos';

  @override
  String get gotIt => 'Entendi';

  @override
  String get chineseTraditional => 'Chinês (tradicional)';

  @override
  String get clockSize => 'Tamanho do relógio';

  @override
  String get addToFavorites => 'Adicionar aos Favoritos';

  @override
  String get removeFromFavorites => 'Remover dos Favoritos';

  @override
  String get setCustomBanner => 'Definir banner personalizado';

  @override
  String get clearCustomBanner => 'Remover banner personalizado';

  @override
  String setBannerError(String error) {
    return 'Falha ao definir o banner: $error';
  }

  @override
  String clearBannerError(String error) {
    return 'Falha ao remover o banner: $error';
  }

  @override
  String get grantUsagePermission => 'Conceder permissão de uso';

  @override
  String get daily => 'Diário';

  @override
  String get weekly => 'Semanal';

  @override
  String get monthly => 'Mensal';

  @override
  String get optionDefault => 'Padrão';

  @override
  String get styleMinimal => 'Minimalista';

  @override
  String get stylePremium => 'Premium';

  @override
  String get styleGlow => 'Brilho';

  @override
  String get styleSquircle => 'Supercírculo';

  @override
  String get styleClassic => 'Clássico';

  @override
  String get styleCapsule => 'Cápsula';

  @override
  String get styleBold => 'Negrito';

  @override
  String get styleRetro => 'Retrô';

  @override
  String get styleElegant => 'Elegante';

  @override
  String get styleNeon => 'Neon';

  @override
  String get stylePixel => 'Pixel';

  @override
  String get styleDigital => 'Digital';

  @override
  String get clockMinimalDescription => 'Fonte fina e elegante';

  @override
  String get clockBoldDescription => 'Fonte grossa e bem visível';

  @override
  String get clockRetroDescription => 'Monoespaçada, estilo terminal retrô';

  @override
  String get clockElegantDescription => 'Fonte clássica com serifa';

  @override
  String get clockNeonDescription => 'Estilo ultrafino e brilhante';

  @override
  String get clockPixelDescription => 'Monoespaçada em negrito, estilo arcade';

  @override
  String get clockDigitalDescription => 'Visual monoespaçado e limpo';

  @override
  String get clearAll => 'Limpar tudo';

  @override
  String get allCaughtUp => 'Tudo em dia!';

  @override
  String get noInputs => 'Nenhuma entrada detectada';

  @override
  String get sectionsReorderHint =>
      'Selecione com ◄ / ► e use ▲ / ▼ para reordenar';

  @override
  String get noApplicationsFound => 'Nenhum aplicativo encontrado';

  @override
  String get lastUsed => 'Último uso';

  @override
  String get customName => 'Nome personalizado';

  @override
  String get customOption => 'Personalizado...';

  @override
  String homeButtonFixHint(String setting) {
    return 'Se você usa o Google TV, ative \"$setting\" para que o botão Home abra este launcher.';
  }

  @override
  String get selectedAccent => 'Cor selecionada';

  @override
  String hideAllFrom(String name) {
    return 'Ocultar tudo de $name';
  }

  @override
  String get playResume => 'Reproduzir / Retomar';

  @override
  String get cardSize => 'Tamanho do cartão';

  @override
  String get maximumItems => 'Máximo de itens';

  @override
  String get hideNearlyFinished => 'Ocultar quase concluídos';

  @override
  String get playbackProgressBar => 'Barra de progresso';

  @override
  String get playbackPercentage => 'Porcentagem de reprodução';

  @override
  String get episodeDetails => 'Detalhes do episódio e do vídeo';

  @override
  String get continueWatchingApps => 'Apps com Continuar assistindo';

  @override
  String blockedCount(int count) {
    return '$count bloqueados';
  }

  @override
  String get manage => 'Gerenciar';

  @override
  String get restoreHiddenPrograms => 'Restaurar programas ocultos';

  @override
  String hiddenCount(int count) {
    return '$count ocultos';
  }

  @override
  String get hiddenProgramsRestored =>
      'Todos os programas ocultos foram restaurados';

  @override
  String get unlimited => 'Ilimitado';

  @override
  String itemsCount(int count) {
    return '$count itens';
  }

  @override
  String get off => 'Desativado';

  @override
  String get watchNextAccess => 'Acesso ao Watch Next';

  @override
  String maxItemsDescription(int count) {
    return 'Mostrar até $count itens recentes';
  }

  @override
  String get unlimitedDescription => 'Mostrar todos os itens disponíveis';

  @override
  String hideThresholdDescription(int percent) {
    return 'Ocultar itens assistidos além de $percent%';
  }

  @override
  String get hideThresholdOffDescription =>
      'Mostrar todos os itens, independentemente do progresso';

  @override
  String get blockedFromContinueWatching => 'Bloqueado em Continuar assistindo';

  @override
  String get allAppsAllowedDescription =>
      'Todos os apps compatíveis podem mostrar itens em Continuar assistindo.';

  @override
  String get unblock => 'Desbloquear';

  @override
  String get activeAppsDescription =>
      'Apps que fornecem itens para Continuar assistindo na sua tela inicial';

  @override
  String get noActiveApps =>
      'Nenhum app fornece itens para Continuar assistindo no momento. Quando apps compatíveis adicionarem itens, eles aparecerão aqui.';

  @override
  String get allInstalledApps => 'Todos os apps instalados';

  @override
  String get allInstalledAppsDescription =>
      'Desative um app para impedir que ele adicione itens a Continuar assistindo';

  @override
  String get blocked => 'Bloqueado';

  @override
  String get allowed => 'Permitido';

  @override
  String deleteSectionTitle(String name) {
    return 'Excluir \"$name\"?';
  }

  @override
  String get deleteSectionDescription =>
      'A seção é removida da tela inicial. Seus aplicativos continuam instalados.';

  @override
  String emptySectionHint(String action) {
    return 'Mantenha OK pressionado em um app e escolha \"$action\" para adicioná-lo aqui.';
  }

  @override
  String get colorPurple => 'Roxo';

  @override
  String get colorTeal => 'Verde-azulado';

  @override
  String get colorBlue => 'Azul';

  @override
  String get colorOrange => 'Laranja';

  @override
  String get colorPink => 'Rosa';

  @override
  String get colorGreen => 'Verde';

  @override
  String get colorWhite => 'Branco';

  @override
  String get colorYellow => 'Amarelo';

  @override
  String get colorRed => 'Vermelho';

  @override
  String get colorCyan => 'Ciano';

  @override
  String get colorIndigo => 'Índigo';

  @override
  String get colorLime => 'Lima';

  @override
  String get colorAmber => 'Âmbar';

  @override
  String get colorRose => 'Rosado';

  @override
  String get colorIceBlue => 'Azul-gelo';
}
