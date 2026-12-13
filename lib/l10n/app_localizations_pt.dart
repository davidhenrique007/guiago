// Hand-written localisations (no code generation): see ADR-015.
import 'dart:ui';

import 'app_localizations.dart';

class AppLocalizationsPt extends AppLocalizations {
  const AppLocalizationsPt() : super(const Locale('pt'));

  static const List<String> _weekdays = <String>[
    'Segunda-feira',
    'Terça-feira',
    'Quarta-feira',
    'Quinta-feira',
    'Sexta-feira',
    'Sábado',
    'Domingo',
  ];

  static const List<String> _weekdaysShort = <String>[
    'Seg',
    'Ter',
    'Qua',
    'Qui',
    'Sex',
    'Sáb',
    'Dom',
  ];

  static const List<String> _months = <String>[
    'Janeiro',
    'Fevereiro',
    'Março',
    'Abril',
    'Maio',
    'Junho',
    'Julho',
    'Agosto',
    'Setembro',
    'Outubro',
    'Novembro',
    'Dezembro',
  ];

  @override
  String weekdayName(int weekday) => _weekdays[weekday - 1];

  @override
  String weekdayShort(int weekday) => _weekdaysShort[weekday - 1];

  @override
  String monthName(int month) => _months[month - 1];

  @override
  String longDate(DateTime date) =>
      '${weekdayName(date.weekday)}, ${date.day} de '
      '${monthName(date.month).toLowerCase()}';

  @override
  String get navHome => 'Início';

  @override
  String get navTasks => 'Tarefas';

  @override
  String get navCalendar => 'Calendário';

  @override
  String get navProgress => 'Progresso';

  @override
  String get navProfile => 'Perfil';

  @override
  String get commonSave => 'Guardar';

  @override
  String get commonSaveFailed => 'Não foi possível guardar.';

  @override
  String minutes(int n) => '$n min';

  @override
  String get profileTitle => 'Perfil';

  @override
  String get profileInsightsTitle => 'Insights';

  @override
  String get profileInsightsSubtitle =>
      'O teu melhor horário e as tarefas que mais concluis.';

  @override
  String get profileLoadError => 'Não foi possível carregar o perfil.';

  @override
  String get profileEditTitle => 'Editar perfil';

  @override
  String get profileNoName => 'Sem nome';

  @override
  String get profileNoObjective => 'Sem objetivo definido';

  @override
  String get fieldName => 'Nome';

  @override
  String get fieldObjective => 'Objetivo principal';

  @override
  String get nameRequired => 'Escreve o teu nome.';

  @override
  String get sectionNotifications => 'NOTIFICAÇÕES';

  @override
  String get sectionAppearance => 'APARÊNCIA';

  @override
  String get sectionLanguage => 'IDIOMA';

  @override
  String get sectionOther => 'OUTRAS CONFIGURAÇÕES';

  @override
  String get rowNotifications => 'Notificações';

  @override
  String get stateEnabled => 'Ativadas';

  @override
  String get stateDisabled => 'Desativadas';

  @override
  String get rowSound => 'Som da notificação';

  @override
  String get rowVibration => 'Vibração';

  @override
  String get vibrationOn => 'Ligada';

  @override
  String get vibrationOff => 'Desligada';

  @override
  String get rowSnooze => 'Snooze padrão';

  @override
  String get rowTolerance => 'Tolerância padrão';

  @override
  String get rowTheme => 'Tema';

  @override
  String get rowLanguage => 'Idioma';

  @override
  String get rowTts => 'Voz (TTS)';

  @override
  String get ttsOn => 'Ativada';

  @override
  String get ttsOff => 'Desativada';

  @override
  String get rowDayStart => 'Início do dia';

  @override
  String get rowDayEnd => 'Fim do dia';

  @override
  String get dayEndBeforeStart => 'O fim do dia tem de ser depois do início.';

  @override
  String get soundSoft => 'GuiaGo — Suave';

  @override
  String get soundAlert => 'GuiaGo — Alerta';

  @override
  String get soundWake => 'GuiaGo — Despertar';

  @override
  String get soundSystem => 'Som do sistema';

  @override
  String get soundNone => 'Sem som';

  @override
  String soundPreview(String name) => 'Ouvir $name';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeDark => 'Escuro';

  @override
  String get calendarTitle => 'Calendário';

  @override
  String get viewDay => 'Dia';

  @override
  String get viewMonth => 'Mês';

  @override
  String get viewYear => 'Ano';

  @override
  String get previousDay => 'Dia anterior';

  @override
  String get nextDay => 'Dia seguinte';

  @override
  String get previousMonth => 'Mês anterior';

  @override
  String get nextMonth => 'Mês seguinte';

  @override
  String get previousYear => 'Ano anterior';

  @override
  String get nextYear => 'Ano seguinte';

  @override
  String yourDay(String window) => 'O teu dia: $window';

  @override
  String get outsideYourDay => 'fora do teu dia';

  @override
  String get newTask => 'Nova tarefa';

  @override
  String dayTasks(int n) => 'Tarefas do dia ($n)';

  @override
  String get noTasksTitle => 'Sem tarefas neste dia';

  @override
  String get noTasksMessage =>
      'As tarefas agendadas para este dia aparecem aqui.';

  @override
  String get calendarLoadError => 'Não foi possível carregar o calendário.';

  @override
  String get yearHint => 'Escolhe um mês para ver os dias e planear tarefas.';

  @override
  String get selectedLabel => 'seleccionado';

  @override
  String dayNumber(int day) => 'Dia $day';

  @override
  String taskCount(int n) => n == 1 ? '1 tarefa' : '$n tarefas';

  @override
  String get statusScheduled => 'Agendada';

  @override
  String get statusTriggered => 'Em curso';

  @override
  String get statusSnoozed => 'Adiada';

  @override
  String get statusCompleted => 'Concluída';

  @override
  String get statusDeclined => 'Recusada';

  @override
  String get statusMissed => 'Perdida';

  @override
  String get statusCancelled => 'Cancelada';

  @override
  String get priorityLow => 'Baixa';

  @override
  String get priorityMedium => 'Média';

  @override
  String get priorityHigh => 'Alta';

  @override
  String get recurrenceNone => 'Nenhuma';

  @override
  String get recurrenceDaily => 'Diária';

  @override
  String get recurrenceWeekly => 'Semanal';

  @override
  String get recurrenceCustom => 'Dias específicos';

  @override
  String get detailWhen => 'Quando';

  @override
  String get detailStatus => 'Estado';

  @override
  String get detailPriority => 'Prioridade';

  @override
  String get detailRepeat => 'Repetição';

  @override
  String get detailTolerance => 'Tolerância';

  @override
  String get detailSnoozes => 'Adiamentos';

  @override
  String get detailEditHint => 'Para editar ou apagar, usa a aba Tarefas.';

  @override
  String get detailLoadError => 'Não foi possível carregar a tarefa.';

  @override
  String get photoTitle => 'Foto de perfil';

  @override
  String get photoCamera => 'Tirar foto';

  @override
  String get photoGallery => 'Escolher da galeria';

  @override
  String get photoRemove => 'Remover foto';

  @override
  String get photoChange => 'Alterar foto';

  @override
  String get photoFailed => 'Não foi possível usar essa foto.';

  @override
  String get greetingMorning => 'Bom dia';

  @override
  String get greetingAfternoon => 'Boa tarde';

  @override
  String get greetingEvening => 'Boa noite';

  @override
  String get tasksTitle => 'Tarefas';

  @override
  String get segmentToday => 'Hoje';

  @override
  String get segmentUpcoming => 'Próximas';

  @override
  String get segmentCompleted => 'Concluídas';

  @override
  String get tasksLoadError => 'Não foi possível carregar as tarefas.';

  @override
  String get deleteTaskTitle => 'Apagar tarefa?';

  @override
  String deleteTaskMessage(String title) =>
      'A tarefa "$title" e os seus alarmes pendentes deixam de '
      'aparecer. O teu histórico e pontuação mantêm-se.';

  @override
  String get actionDelete => 'Apagar';

  @override
  String get actionEdit => 'Editar';

  @override
  String get deleteFailed => 'Não foi possível apagar.';

  @override
  String get emptyNoTasksTitle => 'Ainda sem tarefas';

  @override
  String get emptyNoTasksMessage =>
      'Cria a tua primeira tarefa para começares a organizar o '
      'teu dia.';

  @override
  String get emptyTodayTitle => 'Sem tarefas para hoje';

  @override
  String get emptyTodayMessage => 'Tudo em dia. Aproveita o resto do dia.';

  @override
  String get emptyUpcomingTitle => 'Sem tarefas próximas';

  @override
  String get emptyUpcomingMessage =>
      'As tarefas dos próximos dias aparecem aqui.';

  @override
  String get emptyCompletedTitle => 'Nada concluído ainda';

  @override
  String get emptyCompletedMessage =>
      'As tarefas que resolveres aparecem aqui.';

  @override
  String get editTask => 'Editar tarefa';

  @override
  String get formTitleLabel => 'Título';

  @override
  String get formTitleHint => 'O que precisas de fazer?';

  @override
  String get formDescriptionLabel => 'Descrição (opcional)';

  @override
  String get formDescriptionHint => 'Detalhes extra';

  @override
  String outsideWindowWarning(String window) =>
      'Fora do teu dia ($window). Podes guardar na mesma.';

  @override
  String get formRepeat => 'Repetição';

  @override
  String get formTitleRequired => 'Dá um título à tarefa.';

  @override
  String get formSaveFailed => 'Não foi possível guardar a tarefa.';

  @override
  String get formCreateFailed => 'Não foi possível criar a tarefa.';

  @override
  String get formSaveChanges => 'Guardar alterações';

  @override
  String get formSaveTask => 'Guardar tarefa';

  @override
  String get homeLoadError => 'Não foi possível carregar a tua Home.';

  @override
  String get updateFailed => 'Não foi possível atualizar.';

  @override
  String get homeProgressTitle => 'Progresso de hoje';

  @override
  String homeProgressCaption(int done, int total) =>
      '$done de $total concluídas';

  @override
  String get homeNothingScheduled => 'Nada agendado para hoje.';

  @override
  String get actionSnooze => 'Adiar';

  @override
  String get actionComplete => 'Concluir';

  @override
  String get homeAllDone => 'Tudo em dia por agora.';

  @override
  String get homeNext => 'Próxima';

  @override
  String get homeEmptyTodayMessage =>
      'Cria uma tarefa na aba Tarefas para começares a '
      'organizar o teu dia.';

  @override
  String get bannerTitle => 'Os alarmes podem não tocar';

  @override
  String get bannerBoth =>
      'Activa as notificações e os alarmes exactos para os '
      'lembretes tocarem à hora.';

  @override
  String get bannerNotifications =>
      'Activa as notificações para os lembretes aparecerem.';

  @override
  String get bannerExact =>
      'Activa os alarmes exactos para os lembretes tocarem à '
      'hora certa.';

  @override
  String get bannerOpenSettings => 'Abrir definições';

  @override
  String get progressTitle => 'Meu progresso';

  @override
  String get periodWeek => 'Semana';

  @override
  String get periodMonth => 'Mês';

  @override
  String get progressLoadError => 'Não foi possível carregar o progresso.';

  @override
  String get trendTitle => 'Tendência';

  @override
  String get trendLast7 => 'Últimos 7 dias';

  @override
  String get trendLast30 => 'Últimos 30 dias';

  @override
  String get objectiveHeading => 'OBJETIVO';

  @override
  String get objectiveNone => 'Ainda sem objetivo definido.';

  @override
  String get objectiveHint => 'Define o teu objetivo no Perfil.';

  @override
  String get completionHeading => 'TAXA DE CUMPRIMENTO';

  @override
  String completionSemantics(int percent) =>
      'Taxa de cumprimento $percent por cento';

  @override
  String get completionNoData => 'Taxa de cumprimento sem dados';

  @override
  String get legendCompleted => 'Concluídas';

  @override
  String get legendSnoozed => 'Com snooze';

  @override
  String get legendNotFulfilled => 'Não cumpridas';

  @override
  String get levelHeading => 'NÍVEL ATUAL';

  @override
  String get levelBeginner => 'Iniciante';

  @override
  String get levelConsistent => 'Consistente';

  @override
  String get levelDisciplined => 'Disciplinado';

  @override
  String get levelElite => 'Elite';

  @override
  String pointsToNext(int points, String next) =>
      "Faltam $points ${points == 1 ? 'ponto' : 'pontos'} para $next";

  @override
  String get streakHeading => 'STREAK';

  @override
  String daysCount(int n) => n == 1 ? '1 dia' : '$n dias';

  @override
  String bestStreak(int n) => 'Melhor streak: ${daysCount(n)}';

  @override
  String get insightsPeriod => 'Mês · últimos 30 dias';

  @override
  String get insightsLoadError => 'Não foi possível carregar os insights.';

  @override
  String get insightsSummaryHeading => 'RESUMO GERAL';

  @override
  String get insightsBestTimeHeading => 'MELHOR HORÁRIO PARA PRODUTIVIDADE';

  @override
  String get insightsNoDataTitle => 'Ainda sem dados suficientes';

  @override
  String get insightsNoDataMessage =>
      'Conclui mais tarefas para descobrir o teu melhor '
      'horário.';

  @override
  String get insightsPeak => 'Pico de produtividade';

  @override
  String get insightsTopHeading => 'TAREFAS MAIS CONCLUÍDAS';

  @override
  String get insightsTopEmpty => 'Ainda sem tarefas concluídas';

  @override
  String weekdayInitial(int weekday) => 'STQQSSD'[weekday - 1];

  @override
  String get notificationBody => 'Está agendado para agora.';

  @override
  String get splashSlogan => 'Organize. Aja. Avance.';

  @override
  String get welcomeTitle => 'Bem-vindo ao GuiaGo';

  @override
  String get welcomeSubtitle => 'Não é só lembrar o que precisa fazer.\n'
      'É ajudar a realmente fazer.';

  @override
  String get welcomeStart => 'Começar';

  @override
  String get onboardingSaveFailed =>
      'Não foi possível guardar as suas preferências. Tente '
      'novamente.';

  @override
  String get onboardingLoadFailed =>
      'Não foi possível carregar as suas preferências.';

  @override
  String get onboardingBack => 'Voltar';

  @override
  String get onboardingFinish => 'Concluir';

  @override
  String get onboardingContinue => 'Continuar';

  @override
  String get stepProfileTitle => 'Como quer ser chamado?';

  @override
  String get stepProfileSubtitle =>
      'Vamos usar isto para personalizar a sua experiência.';

  @override
  String get stepProfileName => 'Nome';

  @override
  String get stepProfileNameHint => 'O seu nome';

  @override
  String get stepObjectiveTitle => 'Qual é o seu objetivo principal?';

  @override
  String get stepObjectiveSubtitle =>
      'Ex: estudar todos os dias, treinar 4x por semana, '
      'organizar o trabalho.';

  @override
  String get stepObjectiveLabel => 'Objetivo';

  @override
  String get stepObjectiveHint => 'O que quer alcançar com o GuiaGo';

  @override
  String get stepDayWindowTitle => 'Qual é a sua janela do dia?';

  @override
  String get stepDayWindowSubtitle =>
      'O GuiaGo só agenda alarmes dentro deste horário.';

  @override
  String get stepDayWindowStart => 'Início';

  @override
  String get stepDayWindowEnd => 'Fim';

  @override
  String get stepNotificationsTitle => 'Como quer ser avisado?';

  @override
  String get stepNotificationsSubtitle =>
      'Pode alterar isto mais tarde nas definições.';

  @override
  String get stepNotificationsSwitch => 'Notificações';

  @override
  String get stepNotificationsSwitchHint => 'Alarmes e lembretes de tarefas';

  @override
  String get stepTtsSwitch => 'Leitura por voz (TTS)';

  @override
  String get stepTtsSwitchHint =>
      'O GuiaGo lê a tarefa em voz alta ao disparar';

  @override
  String get stepDefaultsTitle => 'Snooze e tolerância padrão';

  @override
  String get stepDefaultsSubtitle =>
      'Usados quando uma tarefa não define os seus próprios '
      'valores. Pode ajustar por tarefa mais tarde.';

  @override
  String get stepDefaultsSnooze => 'Snooze padrão';

  @override
  String get stepDefaultsTolerance => 'Tolerância padrão';

  @override
  String get alarmOpenFailed => 'Não foi possível abrir o alarme.';

  @override
  String get alarmItsTimeFor => 'Está na hora de';

  @override
  String get alarmDone => 'Concluída';

  @override
  String alarmSnooze(int n) => 'Adiar $n min';

  @override
  String get alarmDecline => 'Não vou fazer';

  @override
  String alarmTolerance(int n) => 'Tempo de tolerância: $n min';

  @override
  String get declineSheetTitle => 'Porque não vai fazer isto agora?';

  @override
  String get declineNoTime => 'Sem tempo';

  @override
  String get declineNotAvailable => 'Não disponível';

  @override
  String get declineNoLongerNeeded => 'Não é mais necessário';

  @override
  String get declineForgot => 'Esqueci';

  @override
  String get declineOther => 'Outro';

  @override
  String get placeholderTitle => 'Em breve';

  @override
  String get placeholderMessage => 'Este ecrã está a ser preparado.';

  @override
  String dayAndMonthUpper(DateTime date) =>
      '${date.day} DE ${monthName(date.month).toUpperCase()}';

  @override
  String get homeLegendCompleted => 'Concluídas';

  @override
  String get homeLegendSnoozed => 'Com Snooze';

  @override
  String get homeLegendMissed => 'Não cumpridas';

  @override
  String get tasksSearchHint => 'Pesquisar tarefas';

  @override
  String get tasksSearchClear => 'Limpar pesquisa';

  @override
  String get tasksNoResultsTitle => 'Nenhuma tarefa encontrada';

  @override
  String get tasksNoResultsMessage => 'Tente outra palavra.';

  @override
  String get calendarLegendPending => 'Pendente';

  @override
  String get calendarLegendDone => 'Concluída';

  @override
  String get achievementsHeading => 'CONQUISTAS';

  @override
  String achievementsSummary(int unlocked, int total) =>
      '$unlocked de $total desbloqueadas';

  @override
  String get achievementsLoadError =>
      'Não foi possível carregar as conquistas.';

  @override
  String get achFirstTaskTitle => 'Primeiro passo';

  @override
  String get achFirstTaskDesc => 'Conclua a sua primeira tarefa.';

  @override
  String get achTasks10Title => 'Em ritmo';

  @override
  String get achTasks10Desc => 'Conclua 10 tarefas.';

  @override
  String get achTasks50Title => 'Imparável';

  @override
  String get achTasks50Desc => 'Conclua 50 tarefas.';

  @override
  String get achTasks100Title => 'Centenário';

  @override
  String get achTasks100Desc => 'Conclua 100 tarefas.';

  @override
  String get achStreak3Title => 'Três em linha';

  @override
  String get achStreak3Desc => 'Chegue a um streak de 3 dias.';

  @override
  String get achStreak7Title => 'Semana perfeita';

  @override
  String get achStreak7Desc => 'Chegue a um streak de 7 dias.';

  @override
  String get achStreak30Title => 'Mês de ferro';

  @override
  String get achStreak30Desc => 'Chegue a um streak de 30 dias.';

  @override
  String get achLevelDisciplinedTitle => 'Disciplinado';

  @override
  String get achLevelDisciplinedDesc => 'Chegue ao nível Disciplinado.';

  @override
  String get achLevelEliteTitle => 'Elite';

  @override
  String get achLevelEliteDesc => 'Chegue ao nível Elite.';

  @override
  String profileScorePoints(int n) => '$n pontos';

  @override
  String get profileStatLevel => 'Nível';

  @override
  String get profileStatScore => 'Pontuação';

  @override
  String get profileStatAchievements => 'Conquistas';

  @override
  String get rowTestNotification => 'Testar notificação';

  @override
  String get testNotificationSent => 'Notificação de teste enviada.';

  @override
  String get testNotificationFailed =>
      'Não foi possível enviar a notificação de teste.';

  @override
  String get testNotificationDisabled => 'Ative as notificações para testar.';

  @override
  String get rowAbout => 'Sobre o GuiaGo';

  @override
  String aboutVersion(String version) => 'Versão $version';

  @override
  String get aboutDescription =>
      'Aplicação de produtividade pessoal que funciona offline. '
      'As suas tarefas e preferências ficam guardadas no seu '
      'telemóvel.';
}
