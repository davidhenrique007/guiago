<!-- Colar no CHANGELOG.md a seguir à secção da Fase 3 (ou da última fase que já lá estiver). Sem cercas ``` à volta. -->

## [Unreleased] — UI alignment (Lotes 1–2)

### Changed
- Dark theme from the approved designs: new `AppColors` values,
  Fraunces / IBM Plex typography, `AppTheme.dark()` replaces
  `AppTheme.light()`.
- `AppCard`, `AppButton`, `AppTextField`, `AppProgress` restyled.
- Home "Hoje" list uses `AppTaskCard`.
- Alarm screen: background/text colors fixed for the dark theme.
- Router: five-branch `StatefulShellRoute` with a bottom bar.

### Added
- `AppTaskCard`, `AppBottomNav`, `AppElevation`, `AppRadius.field/xl`.
- `AppShell`, `AppPlaceholderScreen`.
- ADR-010 (visual identity), ADR-011 (bottom navigation).
- Tests for `AppTaskCard`, `AppBottomNav` and the shell.

## [Unreleased] — UI alignment (Lote 3: Calendário)

### Added
- Calendar tab: Monday–Sunday week strip, long date label and the
  day's occurrences (`CalendarService`, `CalendarController` family
  keyed by local midnight, `CalendarScreen`). Shows only persisted
  occurrences — future recurrences are not projected (spec §12).
- `PtDateLabels` (`core/utils`): shared Portuguese weekday/month names.
- Tests: `CalendarService`, week strip, `CalendarScreen`, `PtDateLabels`.

### Changed
- `HomeGreeting` uses `PtDateLabels`; its text is unchanged.
- Router: Calendar branch uses `CalendarScreen` instead of the placeholder.

## [Unreleased] — Redesign (Lote 6: Integração e acabamentos)

### Added
- `appPage`: fade + small upward slide for screens opened over the tabs
  (create/edit task, alarm, welcome, onboarding); instant with reduced motion.
- System text size is honoured up to 1.4x (`maxTextScaleFactor`); above that
  fixed-height rows would clip.
### Fixed
- Overflow found by the new tests on small screens / large fonts: streak card,
  level card, calendar week strip (7 equal columns, grows with font), `AppButton` long labels (now wrap up to 2 lines), date/time
  picker tiles on the create-task screen.

- Tests: `test/app/small_screen_test.dart` (320x568, 2.0x system font, every
  tab, open create screen).

## [Unreleased] — Redesign (Lote 5: Definições e Notificações)

### Added
- Perfil: row "Testar notificação" (plays the chosen sound/vibration; asks to
  enable notifications first when they are off).
- Perfil: row "Sobre o GuiaGo" + sheet with name, slogan, version and
  description. `AppInfo` holds the version (no new dependency); a test keeps it
  equal to `pubspec.yaml`.
- Tests: `profile_about_test.dart`, `app_info_test.dart`.

## [Unreleased] — UI alignment (Lote 4: Progresso + Insights)

### Added
- "Meu progresso" (Progresso tab): completion ring, streak, level card
  with "Faltam X pontos para <nível>" and the trend chart. Default
  period is now Semana.
- `NextLevelProgress` (pure) + `DashboardSnapshot.nextTier /
  pointsToNextTier / nextTierProgress`, computed in `DashboardService`
  (new optional `policy` parameter, default `LevelPolicy.defaultPolicy`).
  Nothing is shown for the top tier or when recent performance holds
  the level back (0 or negative gap).
- `LevelTierLabel` extension (`performance/presentation`), shared.
- Insights (`/profile/insights`): summary, best productivity hours
  (`ProductivityEngine`, 3 consecutive hours, minimum 10 completions)
  and top 3 completed tasks (`InsightsService`, `InsightsPolicy`).
  The link from Perfil arrives with Lote 5.
- `AppTrendChart`: optional `highlightedIndices` and `dimColor`
  (defaults keep the previous look).

### Removed
- `/dashboard` route and the insights icon on the Home app bar (the
  Progresso tab replaces them).
- `DashboardMetricsGrid` (replaced by the three progress cards).
- Duplicate `dashboard/application/dashboard_providers.dart` (nothing
  imported it; the controller uses `dashboard/data/`).

### Tests
- Updated: `home_screen_test`, `dashboard_screen_test`,
  `dashboard_service_test`. New: `NextLevelProgress`,
  `ProductivityEngine`, `InsightsService`, `InsightsScreen`,
  `AppTrendChart`.

## [Unreleased] — UI alignment (Lotes 5–6: Perfil, Nova tarefa, Alarme)

### Added
- Perfil tab (`ProfileScreen`): avatar initial, name and objective,
  a card linking to Insights (`/profile/insights`) and the read-only
  preferences from onboarding. Editing them is not in this roadmap.
- `SettingsController` (`onboarding/application`): read access to
  `Settings` for screens outside onboarding.
- Nova tarefa: Tolerância and Snooze padrão chips, starting at the
  values saved in `Settings` and passed to `TaskEngine.createTask`.
- `AppButton`: `caution` (amber) and `danger` (coral) variants.
- `PtDateLabels.time` and `PtDateLabels.dayAndMonthUpper`.

### Changed
- Nova tarefa: description right after the title; priority chips in
  Portuguese (Baixa / Média / Alta); button reads "Guardar tarefa".
- Alarm screen: amber bell, "Está na hora de", time and date,
  "Adiar N min" (the task's snooze), "Não vou fazer" and the
  tolerance footer. Behaviour is unchanged.
- Router: Perfil branch uses `ProfileScreen`.

### Tests
- Updated: `alarm_screen_test`, `task_create_screen_test` (taller
  viewport, new button label), `pt_date_labels_test`.
- New: `ProfileScreen`, `SettingsController`, `AppButton`.

## [Unreleased] — Fase 7: Reliability + Offline Recovery

### Added
- `RecoveryService` (`features/recovery`): on app start and on return to the
  foreground it resolves occurrences whose tolerance already closed (missed,
  through `TaskEngine`), re-arms the alarms of live occurrences and notifies
  right away for overdue ones still inside their tolerance.
- `OverdueClassifier`, `RecoveryPolicy`, `RecoveryAction`, `RecoveryReport`.
- `AlarmPermissionChecker` + `PermissionHandlerAlarmPermissionChecker` and
  `alarmPermissionStatusProvider`.
- `AlarmPermissionBanner` on the Home: warns when notifications or exact
  alarms are disabled, with a shortcut to the app settings.
- Android manifest: `RECEIVE_BOOT_COMPLETED` and the
  `flutter_local_notifications` receivers, so alarms survive a reboot.
- ADR-012 (reliability and recovery).
- Tests: `OverdueClassifier`, `RecoveryService` (real Drift in memory, real
  `SchedulerEngine` and `TaskEngine`, fake notifier), permission status and
  the banner.

### Changed
- `GuiaGoApp` runs recovery on start (excluding the occurrence that opened
  the app) and on resume, and reloads Home/Dashboard/Calendar/Insights when
  occurrences were marked missed.
- Home shows the permission banner above the greeting.

### Fixed
- Alarm screen: "Adiar N min" now snoozes for the task's own snooze minutes
  (before, `AlarmRingController.snooze()` always used the 10-minute default).
<!-- Colar no CHANGELOG.md a seguir à secção da Fase 3 (ou da última fase que já lá estiver). Sem cercas ``` à volta. -->

## [Unreleased] — UI alignment (Lotes 1–2)

### Changed
- Dark theme from the approved designs: new `AppColors` values,
  Fraunces / IBM Plex typography, `AppTheme.dark()` replaces
  `AppTheme.light()`.
- `AppCard`, `AppButton`, `AppTextField`, `AppProgress` restyled.
- Home "Hoje" list uses `AppTaskCard`.
- Alarm screen: background/text colors fixed for the dark theme.
- Router: five-branch `StatefulShellRoute` with a bottom bar.

### Added
- `AppTaskCard`, `AppBottomNav`, `AppElevation`, `AppRadius.field/xl`.
- `AppShell`, `AppPlaceholderScreen`.
- ADR-010 (visual identity), ADR-011 (bottom navigation).
- Tests for `AppTaskCard`, `AppBottomNav` and the shell.

## [Unreleased] — UI alignment (Lote 3: Calendário)

### Added
- Calendar tab: Monday–Sunday week strip, long date label and the
  day's occurrences (`CalendarService`, `CalendarController` family
  keyed by local midnight, `CalendarScreen`). Shows only persisted
  occurrences — future recurrences are not projected (spec §12).
- `PtDateLabels` (`core/utils`): shared Portuguese weekday/month names.
- Tests: `CalendarService`, week strip, `CalendarScreen`, `PtDateLabels`.

### Changed
- `HomeGreeting` uses `PtDateLabels`; its text is unchanged.
- Router: Calendar branch uses `CalendarScreen` instead of the placeholder.

## [Unreleased] — UI alignment (Lote 4: Progresso + Insights)

### Added
- "Meu progresso" (Progresso tab): completion ring, streak, level card
  with "Faltam X pontos para <nível>" and the trend chart. Default
  period is now Semana.
- `NextLevelProgress` (pure) + `DashboardSnapshot.nextTier /
  pointsToNextTier / nextTierProgress`, computed in `DashboardService`
  (new optional `policy` parameter, default `LevelPolicy.defaultPolicy`).
  Nothing is shown for the top tier or when recent performance holds
  the level back (0 or negative gap).
- `LevelTierLabel` extension (`performance/presentation`), shared.
- Insights (`/profile/insights`): summary, best productivity hours
  (`ProductivityEngine`, 3 consecutive hours, minimum 10 completions)
  and top 3 completed tasks (`InsightsService`, `InsightsPolicy`).
  The link from Perfil arrives with Lote 5.
- `AppTrendChart`: optional `highlightedIndices` and `dimColor`
  (defaults keep the previous look).

### Removed
- `/dashboard` route and the insights icon on the Home app bar (the
  Progresso tab replaces them).
- `DashboardMetricsGrid` (replaced by the three progress cards).
- Duplicate `dashboard/application/dashboard_providers.dart` (nothing
  imported it; the controller uses `dashboard/data/`).

### Tests
- Updated: `home_screen_test`, `dashboard_screen_test`,
  `dashboard_service_test`. New: `NextLevelProgress`,
  `ProductivityEngine`, `InsightsService`, `InsightsScreen`,
  `AppTrendChart`.

## [Unreleased] — UI alignment (Lotes 5–6: Perfil, Nova tarefa, Alarme)

### Added
- Perfil tab (`ProfileScreen`): avatar initial, name and objective,
  a card linking to Insights (`/profile/insights`) and the read-only
  preferences from onboarding. Editing them is not in this roadmap.
- `SettingsController` (`onboarding/application`): read access to
  `Settings` for screens outside onboarding.
- Nova tarefa: Tolerância and Snooze padrão chips, starting at the
  values saved in `Settings` and passed to `TaskEngine.createTask`.
- `AppButton`: `caution` (amber) and `danger` (coral) variants.
- `PtDateLabels.time` and `PtDateLabels.dayAndMonthUpper`.

### Changed
- Nova tarefa: description right after the title; priority chips in
  Portuguese (Baixa / Média / Alta); button reads "Guardar tarefa".
- Alarm screen: amber bell, "Está na hora de", time and date,
  "Adiar N min" (the task's snooze), "Não vou fazer" and the
  tolerance footer. Behaviour is unchanged.
- Router: Perfil branch uses `ProfileScreen`.

### Tests
- Updated: `alarm_screen_test`, `task_create_screen_test` (taller
  viewport, new button label), `pt_date_labels_test`.
- New: `ProfileScreen`, `SettingsController`, `AppButton`.

## [Unreleased] — Fase 8, Lote B: editar/apagar, Início só leitura, acções rápidas

### Added
- Aba Tarefas: tocar numa tarefa pendente abre "Editar" / "Apagar"
  (confirmação antes de apagar). Concluídas ficam só de leitura.
- Rota `/tasks/edit/:taskId`; `TaskCreateScreen(taskId:)` edita com o mesmo
  formulário e guarda via `TaskEngine.editTask`.
- `TasksService.loadForEdit` / `TaskEditDraft`.
- Início: botões "Concluir" e "Adiar" na próxima tarefa e na lista de hoje.
  `HomeTaskActions` passa a ocorrência por `triggered` antes de a resolver
  (a máquina de estados não é contornada); "Adiar" só existe quando a tarefa
  já está na hora e usa o `defaultSnoozeMinutes` da tarefa.
- `refreshTaskViews(ref)` (`lib/app/`): recarrega Tarefas, Início,
  Calendário, Progresso e Insights depois de qualquer alteração.

### Removed
- Botão "+" do Início e do Calendário. Criar tarefa só na aba Tarefas.

### Tests
- `home_task_actions_test`, `home_quick_actions_test`,
  `tasks_edit_remove_test`, `tasks_edit_draft_test`,
  `calendar_read_only_test`.

## [Unreleased] — Fase 8, Lote A: aba Tarefas + motor seguro

### Added
- `TaskEngine.removeTask`: "apagar" para o utilizador. Arquiva a tarefa,
  cancela as ocorrências `scheduled`/`snoozed` (via máquina de estados) e os
  seus alarmes; mantém o histórico (completed/declined/missed).
- `TaskEngine.editTask`: grava a tarefa e reagenda a ocorrência viva e o
  alarme (não toca numa ocorrência `triggered`).
- Aba Tarefas real (`TasksScreen`): Hoje / Próximas / Concluídas, botão "+",
  estado vazio. `TasksService`, `TasksController`, `TasksSnapshot`.

### Changed
- `app_router.dart`: a aba Tarefas deixa de ser placeholder.

### Notes
- `removeTask` não faz DELETE físico: eventos, alarmes e pontuações
  referenciam as ocorrências.
- Testes: `task_engine_remove_edit_test`, `tasks_service_test`,
  `tasks_screen_test`.

## [Unreleased] — Fase 7: Reliability + Offline Recovery

### Added
- `RecoveryService` (`features/recovery`): on app start and on return to the
  foreground it resolves occurrences whose tolerance already closed (missed,
  through `TaskEngine`), re-arms the alarms of live occurrences and notifies
  right away for overdue ones still inside their tolerance.
- `OverdueClassifier`, `RecoveryPolicy`, `RecoveryAction`, `RecoveryReport`.
- `AlarmPermissionChecker` + `PermissionHandlerAlarmPermissionChecker` and
  `alarmPermissionStatusProvider`.
- `AlarmPermissionBanner` on the Home: warns when notifications or exact
  alarms are disabled, with a shortcut to the app settings.
- Android manifest: `RECEIVE_BOOT_COMPLETED` and the
  `flutter_local_notifications` receivers, so alarms survive a reboot.
- ADR-012 (reliability and recovery).
- Tests: `OverdueClassifier`, `RecoveryService` (real Drift in memory, real
  `SchedulerEngine` and `TaskEngine`, fake notifier), permission status and
  the banner.

### Changed
- `GuiaGoApp` runs recovery on start (excluding the occurrence that opened
  the app) and on resume, and reloads Home/Dashboard/Calendar/Insights when
  occurrences were marked missed.
- Home shows the permission banner above the greeting.

### Fixed
- Alarm screen: "Adiar N min" now snoozes for the task's own snooze minutes
  (before, `AlarmRingController.snooze()` always used the 10-minute default).


<!-- Colar no CHANGELOG.md a seguir à secção da Fase 3 (ou da última fase que já lá estiver). Sem cercas ``` à volta. -->

## [Unreleased] — UI alignment (Lotes 1–2)

### Changed
- Dark theme from the approved designs: new `AppColors` values,
  Fraunces / IBM Plex typography, `AppTheme.dark()` replaces
  `AppTheme.light()`.
- `AppCard`, `AppButton`, `AppTextField`, `AppProgress` restyled.
- Home "Hoje" list uses `AppTaskCard`.
- Alarm screen: background/text colors fixed for the dark theme.
- Router: five-branch `StatefulShellRoute` with a bottom bar.

### Added
- `AppTaskCard`, `AppBottomNav`, `AppElevation`, `AppRadius.field/xl`.
- `AppShell`, `AppPlaceholderScreen`.
- ADR-010 (visual identity), ADR-011 (bottom navigation).
- Tests for `AppTaskCard`, `AppBottomNav` and the shell.

## [Unreleased] — UI alignment (Lote 3: Calendário)

### Added
- Calendar tab: Monday–Sunday week strip, long date label and the
  day's occurrences (`CalendarService`, `CalendarController` family
  keyed by local midnight, `CalendarScreen`). Shows only persisted
  occurrences — future recurrences are not projected (spec §12).
- `PtDateLabels` (`core/utils`): shared Portuguese weekday/month names.
- Tests: `CalendarService`, week strip, `CalendarScreen`, `PtDateLabels`.

### Changed
- `HomeGreeting` uses `PtDateLabels`; its text is unchanged.
- Router: Calendar branch uses `CalendarScreen` instead of the placeholder.

## [Unreleased] — UI alignment (Lote 4: Progresso + Insights)

### Added
- "Meu progresso" (Progresso tab): completion ring, streak, level card
  with "Faltam X pontos para <nível>" and the trend chart. Default
  period is now Semana.
- `NextLevelProgress` (pure) + `DashboardSnapshot.nextTier /
  pointsToNextTier / nextTierProgress`, computed in `DashboardService`
  (new optional `policy` parameter, default `LevelPolicy.defaultPolicy`).
  Nothing is shown for the top tier or when recent performance holds
  the level back (0 or negative gap).
- `LevelTierLabel` extension (`performance/presentation`), shared.
- Insights (`/profile/insights`): summary, best productivity hours
  (`ProductivityEngine`, 3 consecutive hours, minimum 10 completions)
  and top 3 completed tasks (`InsightsService`, `InsightsPolicy`).
  The link from Perfil arrives with Lote 5.
- `AppTrendChart`: optional `highlightedIndices` and `dimColor`
  (defaults keep the previous look).

### Removed
- `/dashboard` route and the insights icon on the Home app bar (the
  Progresso tab replaces them).
- `DashboardMetricsGrid` (replaced by the three progress cards).
- Duplicate `dashboard/application/dashboard_providers.dart` (nothing
  imported it; the controller uses `dashboard/data/`).

### Tests
- Updated: `home_screen_test`, `dashboard_screen_test`,
  `dashboard_service_test`. New: `NextLevelProgress`,
  `ProductivityEngine`, `InsightsService`, `InsightsScreen`,
  `AppTrendChart`.

## [Unreleased] — UI alignment (Lotes 5–6: Perfil, Nova tarefa, Alarme)

### Added
- Perfil tab (`ProfileScreen`): avatar initial, name and objective,
  a card linking to Insights (`/profile/insights`) and the read-only
  preferences from onboarding. Editing them is not in this roadmap.
- `SettingsController` (`onboarding/application`): read access to
  `Settings` for screens outside onboarding.
- Nova tarefa: Tolerância and Snooze padrão chips, starting at the
  values saved in `Settings` and passed to `TaskEngine.createTask`.
- `AppButton`: `caution` (amber) and `danger` (coral) variants.
- `PtDateLabels.time` and `PtDateLabels.dayAndMonthUpper`.

### Changed
- Nova tarefa: description right after the title; priority chips in
  Portuguese (Baixa / Média / Alta); button reads "Guardar tarefa".
- Alarm screen: amber bell, "Está na hora de", time and date,
  "Adiar N min" (the task's snooze), "Não vou fazer" and the
  tolerance footer. Behaviour is unchanged.
- Router: Perfil branch uses `ProfileScreen`.

### Tests
- Updated: `alarm_screen_test`, `task_create_screen_test` (taller
  viewport, new button label), `pt_date_labels_test`.
- New: `ProfileScreen`, `SettingsController`, `AppButton`.

## [Unreleased] — Fase 9, Lote J: tema Claro / Escuro / Sistema

### Added
- Perfil → **APARÊNCIA → Tema** (Claro / Escuro / Sistema), guardado em
  `Settings.themeMode` (por defeito `dark`; base de dados v6 → v7).
- `AppPalette` (dark = a original, light = nova, contraste AA), `AppTheme.light()`,
  `AppThemeMode`, `PaletteScope` (`themedAppBuilder`) e `themeModeProvider`.
- `docs/adr/ADR-014-light-dark-system-theme.md`.

### Changed
- `AppColors`: de constantes para getters da paleta ativa (mesmos nomes).
  `const` retirado onde havia cores (32 sítios em 24 arquivos).
- `MaterialApp.router` usa `theme` + `darkTheme` + `themeMode`, sem animação de
  tema (a paleta troca de uma vez).
- `AppTrendChart.dimColor` passa a opcional (o padrão já não pode ser constante).
- Painters do gráfico e do anel repintam quando o tema muda.

### Notes
- Depois de copiar: `dart run build_runner build -d`.
- Rever visualmente cada ecrã no tema claro (checklist §8).

### Tests
- New: `app_palette_test` (cores seguem a paleta, contraste AA, temas, modos),
  `theme_switching_test` (troca em tempo real, incl. Sistema).
- Updated: `profile_sound_test` (Aparência), `settings_alarm_fields_test`.

## [Unreleased] — Fase 9, Lote I: Início/Fim do dia ligados à app

### Added
- `DayWindow` (domínio): o "teu dia" (Início → Fim do dia do Perfil).
- Calendário (Dia): mostra "O teu dia: 07:00–22:00" e marca as tarefas fora
  dele com "· fora do teu dia".
- Formulário de tarefa: aviso (sem bloquear) quando a hora fica fora do dia;
  um dia futuro começa às 09:00, ou no início do dia se 09:00 for antes dele.

### Notes
- O significado de Início/Fim do dia não mudou (continuam a ser só o teu
  intervalo de dia); agora a app usa-o. Não bloqueia nem muda alarmes.

### Tests
- New: `day_window_test`, `day_window_screens_test`.

## [Unreleased] — Fase 9, Lote H: som, vibração e Notificações reais

### Added
- Perfil, grupo **NOTIFICAÇÕES**: Som da notificação (GuiaGo — Suave / Alerta /
  Despertar, Som do sistema, Sem som) com botão ▶ para ouvir antes de escolher,
  e Vibração ligada/desligada. Ficam guardados (`Settings.notificationSound`,
  `vibrationEnabled`; base de dados v5 → v6, migração `addColumn`).
- `NotificationService` usa as preferências ao agendar: um canal Android por
  combinação som + vibração (`AlarmChannelSpec`); a combinação antiga (som do
  sistema com vibração) mantém o canal `guiago_alarms`.
- Notificações desligadas: não se agenda nada; ao desligar cancelam-se os alarmes
  pendentes e ao ligar (ou mudar som/vibração) rearmam-se (`AlarmPreferencesApplier`
  → `RecoveryService`).
- 3 sons em `android/app/src/main/res/raw` (+ `keep.xml` para o build release).
- `NotificationSound`, `AlarmPreferences(Source)`, `AlarmSoundPreviewer`,
  `ProfileSoundPicker`.

### Notes
- Depois de copiar: `dart run build_runner build -d` (Drift/Freezed). O ▶
  só toca em Android real (usa uma notificação de teste no canal escolhido).

### Tests
- New: `notification_sound_test`, `alarm_preferences_applier_test`,
  `settings_alarm_fields_test` (inclui migração v5→v6), `profile_sound_test`.
- Updated: `profile_edit_test` (notificador falso).

## [Unreleased] — Fase 9, Lote G: Calendário Dia | Mês | Ano

### Added
- Calendário: seletor **Dia | Mês | Ano**. Dia = faixa da semana (já existia) +
  setas de dia + lista ordenada por hora ("Tarefas do dia (N)").
- Vista **Ano**: 12 meses com contagem de tarefas, setas de ano sem limite;
  tocar num mês abre-o na vista Mês.
- **Nova tarefa** no Calendário (Dia e Mês), para o dia escolhido, de hoje em
  diante. Abre o mesmo formulário da aba Tarefas com a data preenchida
  (futuro começa às 09:00). O alarme usa o agendador existente.
- `CalendarService.loadYear`, `CalendarYearController`, `CalendarYearSnapshot`.

### Changed
- `CalendarViewMode`: `week` → `day`, novo `year` (`Semana` deixa de existir
  como botão; a faixa da semana continua dentro de Dia).
- Formulário de tarefa: o limite da data passa de 1 para 5 anos.
- `refreshTaskViews` também recarrega a vista Ano.
- Rota `taskCreate` aceita `extra: DateTime` (dia inicial).

### Tests
- New: `calendar_year_service_test`, `calendar_year_grid_test`,
  `calendar_views_test` (inclui planear uma tarefa para janeiro do ano seguinte).
- Updated: `calendar_read_only_test` (agora há botão "Nova tarefa", nunca FAB).

## [Unreleased] — Fase 8, Lote F: permissões, TTS e fecho

### Added
- Pedido de permissões ao criar a primeira tarefa (`AlarmPermissionPrompter`,
  `AlarmPermissionRequester`): uma vez por execução, só se faltar algo e só
  com notificações ativas. Uma recusa não bloqueia a criação.
- `docs/QA_FASE8_CHECKLIST.md` (testes em telemóvel real) e
  `docs/adr/ADR-013-edit-remove-tasks-and-permissions.md`.

### Changed
- `AlarmRingController` só lê a tarefa em voz alta se a Voz (TTS) estiver ligada.
- Renomeado `SettingsController.update` → `saveChange` (colidia com o
  `update` do `AsyncNotifier`).

### Tests
- New: `alarm_permission_prompter_test`, `alarm_ring_tts_setting_test`.
- Updated: `task_create_screen_test` (pede permissões só ao criar com sucesso).

## [Unreleased] — Fase 8, Lote E: Perfil editável + objetivo no Progresso

### Added
- `SettingsController.saveChange(change)`: guarda e só então publica o estado.
- Perfil: editar nome e objetivo principal (folha "Editar perfil").
- Perfil: Notificações e Voz (TTS) com interruptor; Snooze, Tolerância,
  Início e Fim do dia editáveis (o fim tem de ser depois do início).
- Progresso: cartão "OBJETIVO" com o objetivo principal (ou convite a defini-lo).

### Notes
- Notificações, TTS e janela do dia ficam guardados mas ainda não são
  aplicados pelo agendador / ecrã de alarme (a decidir no Lote F).

### Tests
- New: `settings_controller_update_test`, `profile_edit_test`,
  `objective_card_test`.

## [Unreleased] — Fase 8, Lote D: Calendário com mês e detalhe da tarefa

### Added
- Calendário: seletor Semana / Mês. A vista mês é uma grelha com segunda-feira
  primeiro, setas de mês anterior/seguinte e um ponto nos dias com tarefas.
  O dia seleccionado mostra a sua lista por baixo (é a vista "dia").
- Tocar numa tarefa abre um detalhe só de leitura (descrição, quando, estado,
  prioridade, repetição, tolerância, adiamentos). Editar/apagar continua na
  aba Tarefas.
- `CalendarService.loadMonth` (uma só query por mês, sem consultar tarefas) e
  `loadDetail`; `CalendarMonthController`; `calendarTaskDetailProvider`.

### Changed
- `refreshTaskViews` também recarrega o mês.

### Not included
- Vista Ano (fora do MVP).

## [Unreleased] — Fase 8, Lote C: gesto entre abas + estados vazios

### Added
- `ShellSwipeDetector` + `AppShell`: deslizar para o lado muda de aba
  (esquerda = seguinte, direita = anterior; sem dar a volta). Só com um
  gesto rápido e só na raiz de cada aba — num ecrã interno (ex.: Insights)
  o gesto fica desligado. A faixa semanal e os gráficos não rolam na
  horizontal, por isso não há conflito hoje; um scroll horizontal futuro
  ganha o gesto por estar mais fundo na árvore.
- `empty_states_test`: as seis abas com a base de dados vazia.

### Changed
- Calendário: o texto do dia vazio já não manda "tocar em +"
  (o botão deixou de existir no Lote B).

## [Unreleased] — Fase 8, Lote B: editar/apagar, Início só leitura, acções rápidas

### Added
- Aba Tarefas: tocar numa tarefa pendente abre "Editar" / "Apagar"
  (confirmação antes de apagar). Concluídas ficam só de leitura.
- Rota `/tasks/edit/:taskId`; `TaskCreateScreen(taskId:)` edita com o mesmo
  formulário e guarda via `TaskEngine.editTask`.
- `TasksService.loadForEdit` / `TaskEditDraft`.
- Início: botões "Concluir" e "Adiar" na próxima tarefa e na lista de hoje.
  `HomeTaskActions` passa a ocorrência por `triggered` antes de a resolver
  (a máquina de estados não é contornada); "Adiar" só existe quando a tarefa
  já está na hora e usa o `defaultSnoozeMinutes` da tarefa.
- `refreshTaskViews(ref)` (`lib/app/`): recarrega Tarefas, Início,
  Calendário, Progresso e Insights depois de qualquer alteração.

### Removed
- Botão "+" do Início e do Calendário. Criar tarefa só na aba Tarefas.

### Tests
- `home_task_actions_test`, `home_quick_actions_test`,
  `tasks_edit_remove_test`, `tasks_edit_draft_test`,
  `calendar_read_only_test`.

## [Unreleased] — Fase 8, Lote A: aba Tarefas + motor seguro

### Added
- `TaskEngine.removeTask`: "apagar" para o utilizador. Arquiva a tarefa,
  cancela as ocorrências `scheduled`/`snoozed` (via máquina de estados) e os
  seus alarmes; mantém o histórico (completed/declined/missed).
- `TaskEngine.editTask`: grava a tarefa e reagenda a ocorrência viva e o
  alarme (não toca numa ocorrência `triggered`).
- Aba Tarefas real (`TasksScreen`): Hoje / Próximas / Concluídas, botão "+",
  estado vazio. `TasksService`, `TasksController`, `TasksSnapshot`.

### Changed
- `app_router.dart`: a aba Tarefas deixa de ser placeholder.

### Notes
- `removeTask` não faz DELETE físico: eventos, alarmes e pontuações
  referenciam as ocorrências.
- Testes: `task_engine_remove_edit_test`, `tasks_service_test`,
  `tasks_screen_test`.

## [Unreleased] — Fase 7: Reliability + Offline Recovery

### Added
- `RecoveryService` (`features/recovery`): on app start and on return to the
  foreground it resolves occurrences whose tolerance already closed (missed,
  through `TaskEngine`), re-arms the alarms of live occurrences and notifies
  right away for overdue ones still inside their tolerance.
- `OverdueClassifier`, `RecoveryPolicy`, `RecoveryAction`, `RecoveryReport`.
- `AlarmPermissionChecker` + `PermissionHandlerAlarmPermissionChecker` and
  `alarmPermissionStatusProvider`.
- `AlarmPermissionBanner` on the Home: warns when notifications or exact
  alarms are disabled, with a shortcut to the app settings.
- Android manifest: `RECEIVE_BOOT_COMPLETED` and the
  `flutter_local_notifications` receivers, so alarms survive a reboot.
- ADR-012 (reliability and recovery).
- Tests: `OverdueClassifier`, `RecoveryService` (real Drift in memory, real
  `SchedulerEngine` and `TaskEngine`, fake notifier), permission status and
  the banner.

### Changed
- `GuiaGoApp` runs recovery on start (excluding the occurrence that opened
  the app) and on resume, and reloads Home/Dashboard/Calendar/Insights when
  occurrences were marked missed.
- Home shows the permission banner above the greeting.

### Fixed
- Alarm screen: "Adiar N min" now snoozes for the task's own snooze minutes
  (before, `AlarmRingController.snooze()` always used the 10-minute default).

## [Unreleased] — Fase 9, Lote K (idioma PT/EN)

### Added
- Perfil → IDIOMA: Português / English, aplicado na hora e guardado
  (`Settings.languageCode`, base de dados v8).
- `lib/l10n`: `AppLocalizations` (+ PT/EN), `AppLanguage`, `languageProvider`,
  `context.l10n` (cai para Português sem localização instalada). ADR-015.
- `flutter_localizations` no `pubspec.yaml`; `MaterialApp` com `locale`,
  `supportedLocales` e delegates.
- Testes: textos e datas PT/EN, troca de idioma no Perfil, Calendário em
  inglês, persistência e migração.

### Changed
- Perfil, barra de navegação, Calendário (Dia/Mês/Ano e detalhe) e saudação do
  Início usam `context.l10n`. Nomes de som, tema e estado vêm das traduções.
- `TaskDetailSheet.statusLabel/priorityLabel/recurrenceLabel` recebem o
  `AppLocalizations`; `AppShell.itemsFor(l10n)` (e `AppShell.items` em PT).

### Known gaps
- Tarefas, alarme, Progresso, Insights, onboarding e notificações ainda em
  português (próximo lote).

## [Unreleased] — Fase 9, Lote P (foto de perfil)

### Added
- Perfil: tocar no avatar abre "Foto de perfil" (Tirar foto, Escolher da
  galeria, Remover foto). A foto aparece no cabeçalho do Perfil; sem foto (ou
  se o ficheiro desaparecer) mostra a inicial.
- `ProfilePhotoStore` (domínio) + `ImagePickerProfilePhotoStore` (`image_picker`):
  cópia redimensionada (768 px, JPEG 85) na pasta da app; a anterior é apagada.
- `Settings.photoPath` (base de dados v9, coluna `photo_path`).
- Dependência: `image_picker`. Sem permissões novas no Android (seletor de fotos
  e app de câmara do sistema).
- Testes: avatar, fluxo no Perfil (galeria, câmara, cancelar, falha, remover),
  persistência.

## [Unreleased] — Fase 9 (resumo e fecho, Lote L)

Lotes: E (perfil editável), F (permissões + TTS), G (Calendário Dia/Mês/Ano),
H (som e vibração), I (janela do dia), J (tema claro/escuro/sistema),
K (idioma PT/EN), P (foto de perfil).

### Added
- `docs/FASE9_RELATORIO.md`: relatório de fecho da Fase 9.
- QA §11 "Android real": roteiro para telemóvel físico (app fechada, ecrã
  bloqueado, reinício, sons, vibração, snooze, poupança de bateria).

### Changed
- Limitações conhecidas atualizadas (idioma parcial, foto só local).
- Base de dados: v5 → v9 (`notification_sound`, `vibration_enabled`,
  `theme_mode`, `language_code`, `photo_path`), todas com migração.

## [Unreleased] — Fase 9, Lote K2a (idioma: Tarefas, Início, Progresso, Insights)

### Changed
- Tarefas (lista, estados vazios, ações, formulário de criar/editar, seletores
  de prioridade/repetição/minutos), Início (progresso, próxima tarefa, lista,
  aviso de permissões), Progresso (taxa, nível, streak, tendência, objetivo) e
  Insights passam a usar `context.l10n` (PT/EN).
- `TaskLabels` (estados, prioridades, repetições) e `LevelTierNames` partilham
  os nomes traduzidos; `TaskDetailSheet.*Label` delegam em `TaskLabels`.
- O selo de prioridade do Início mostra "Alta/Média/Baixa" em vez de `high`.

### Known gaps
- Ainda em português: onboarding, ecrã do alarme, motivos de recusa, voz (TTS)
  e texto das notificações (Lote K2b).

## [Unreleased] — Fase 9, Lote K2b (idioma: onboarding, alarme, voz, notificações)

### Added
- `AppLocalizations.dayAndMonthUpper` ("14 DE AGOSTO" / "AUGUST 14").
- `DeclineReasonLabels.localized` (motivos de recusa PT/EN).
- `AlarmPreferences.languageCode`; `TtsService.voiceLocale` (`pt-PT` / `en-US`).
- Perfil: ícone à esquerda de cada linha das definições.

### Changed
- Boas-vindas, splash, os 5 passos do onboarding, ecrã do alarme, folha de
  motivos de recusa e ecrã "Em breve" usam `context.l10n` (PT/EN).
- A voz (TTS) fala com a voz do idioma escolhido.
- O corpo da notificação agendada segue o idioma escolhido
  (`SchedulerEngine` recebe `AlarmPreferencesSource` opcional).
- Mudar o idioma no Perfil volta a armar os alarmes já agendados.

### Known gaps
- Título/descrição das tarefas (texto do utilizador), nomes dos canais Android
  e texto da notificação de teste de som continuam em português.

## [Unreleased] — Redesign, Lote 1 (fundação visual)

### Added
- `AppAnimatedBackground` + `AppBackgroundPainter`: ondas luminosas, brilhos e
  partículas só no fundo; pára com movimento reduzido, em segundo plano e com
  a rota escondida. ADR-016.

### Changed
- Paleta escura: azul-marinho + esmeralda (contraste AA mantido).
- Ecrãs com `Scaffold`/`AppBar` transparentes sobre o fundo animado.

## [Unreleased] — Redesign, Lote 2 (Início e Tarefas)

### Added
- `AppProgressRing`: anel de progresso com gradiente e percentagem.
- Início: anel de progresso de hoje com legenda (Concluídas / Com Snooze /
  Não cumpridas), avatar na saudação e, por baixo da lista, streak, nível e
  tendência dos últimos 7 dias (os mesmos números do separador Progresso).
- Tarefas: pesquisa por título (ignora maiúsculas) e estado "nenhuma tarefa
  encontrada".
- `HomeSnapshot.snoozedCount` / `notFulfilledCount`.

### Regra da percentagem de produtividade (Início)
`concluídas / agendadas para hoje`. Tarefas com snooze, perdidas ou recusadas
contam no total mas não como concluídas. Sem tarefas hoje: 0 %.

### Pendente (ainda não feito neste lote)
- Conclusão rápida e adiamento a partir da lista do separador Tarefas (existem
  no Início, para as tarefas de hoje).
- Filtros por prioridade/estado no separador Tarefas.

## [Unreleased] — Redesign, Lote 3 (Calendário)

### Added
- Mês: pontos por tarefa (até 3) em cada dia — verdes quando tudo está
  concluído, âmbar enquanto houver pendentes — e uma legenda por baixo da
  grelha (`CalendarLegend`).
- Ano: cada mês é tingido conforme a sua actividade em relação ao mês mais
  cheio do ano (`intensityOf`), para ver onde há mais concentração.
- `CalendarMonthSnapshot.completedCountByDay` / `completedFor`.

### Já existia (Fase 9) e não foi tocado
- Vistas Dia/Mês/Ano, navegação por dia/mês/ano, criação de tarefa a partir
  do dia escolhido, várias tarefas por dia, detalhe da tarefa, janela do dia.

## [Unreleased] — Redesign, Lote 4 (Progresso e Perfil)

### Added
- Conquistas: 9, calculadas (sem tabela nova) a partir das tarefas concluídas,
  do melhor streak e do nível — primeira tarefa; 10/50/100 tarefas; streak de
  3/7/30 dias; níveis Disciplinado e Elite. Feature `achievements`
  (domain/application/data/presentation).
- Progresso: cartão "Conquistas" com o estado e o avanço de cada uma.
- Perfil: cartão com nível, pontuação e conquistas desbloqueadas.
- As conquistas recarregam com as restantes vistas (`refreshTaskViews`).

### Já existia e não foi tocado
- Progresso: percentagem, períodos hoje/semana/mês, tendência, streak, nível.
- Perfil: foto, nome, objetivo, definições, Insights.

### Pendente
- Histórico de produtividade por dia e evolução de hábitos além da tendência
  existente (7/30 dias).
