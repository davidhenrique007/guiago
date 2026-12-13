// Hand-written localisations (no code generation): see ADR-015.
import 'dart:ui';

import 'app_localizations.dart';

class AppLocalizationsEn extends AppLocalizations {
  const AppLocalizationsEn() : super(const Locale('en'));

  static const List<String> _weekdays = <String>[
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday',
  ];

  static const List<String> _weekdaysShort = <String>[
    'Mon',
    'Tue',
    'Wed',
    'Thu',
    'Fri',
    'Sat',
    'Sun',
  ];

  static const List<String> _months = <String>[
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];

  @override
  String weekdayName(int weekday) => _weekdays[weekday - 1];

  @override
  String weekdayShort(int weekday) => _weekdaysShort[weekday - 1];

  @override
  String monthName(int month) => _months[month - 1];

  @override
  String longDate(DateTime date) =>
      '${weekdayName(date.weekday)}, ${monthName(date.month)} ${date.day}';

  @override
  String get navHome => 'Home';

  @override
  String get navTasks => 'Tasks';

  @override
  String get navCalendar => 'Calendar';

  @override
  String get navProgress => 'Progress';

  @override
  String get navProfile => 'Profile';

  @override
  String get commonSave => 'Save';

  @override
  String get commonSaveFailed => 'Could not save.';

  @override
  String minutes(int n) => '$n min';

  @override
  String get profileTitle => 'Profile';

  @override
  String get profileInsightsTitle => 'Insights';

  @override
  String get profileInsightsSubtitle =>
      'Your best time of day and the tasks you complete most.';

  @override
  String get profileLoadError => 'Could not load your profile.';

  @override
  String get profileEditTitle => 'Edit profile';

  @override
  String get profileNoName => 'No name';

  @override
  String get profileNoObjective => 'No objective set';

  @override
  String get fieldName => 'Name';

  @override
  String get fieldObjective => 'Main objective';

  @override
  String get nameRequired => 'Enter your name.';

  @override
  String get sectionNotifications => 'NOTIFICATIONS';

  @override
  String get sectionAppearance => 'APPEARANCE';

  @override
  String get sectionLanguage => 'LANGUAGE';

  @override
  String get sectionOther => 'OTHER SETTINGS';

  @override
  String get rowNotifications => 'Notifications';

  @override
  String get stateEnabled => 'On';

  @override
  String get stateDisabled => 'Off';

  @override
  String get rowSound => 'Notification sound';

  @override
  String get rowVibration => 'Vibration';

  @override
  String get vibrationOn => 'On';

  @override
  String get vibrationOff => 'Off';

  @override
  String get rowSnooze => 'Default snooze';

  @override
  String get rowTolerance => 'Default tolerance';

  @override
  String get rowTheme => 'Theme';

  @override
  String get rowLanguage => 'Language';

  @override
  String get rowTts => 'Voice (TTS)';

  @override
  String get ttsOn => 'On';

  @override
  String get ttsOff => 'Off';

  @override
  String get rowDayStart => 'Start of day';

  @override
  String get rowDayEnd => 'End of day';

  @override
  String get dayEndBeforeStart => 'The end of the day must be after the start.';

  @override
  String get soundSoft => 'GuiaGo — Soft';

  @override
  String get soundAlert => 'GuiaGo — Alert';

  @override
  String get soundWake => 'GuiaGo — Wake up';

  @override
  String get soundSystem => 'System sound';

  @override
  String get soundNone => 'No sound';

  @override
  String soundPreview(String name) => 'Listen to $name';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get calendarTitle => 'Calendar';

  @override
  String get viewDay => 'Day';

  @override
  String get viewMonth => 'Month';

  @override
  String get viewYear => 'Year';

  @override
  String get previousDay => 'Previous day';

  @override
  String get nextDay => 'Next day';

  @override
  String get previousMonth => 'Previous month';

  @override
  String get nextMonth => 'Next month';

  @override
  String get previousYear => 'Previous year';

  @override
  String get nextYear => 'Next year';

  @override
  String yourDay(String window) => 'Your day: $window';

  @override
  String get outsideYourDay => 'outside your day';

  @override
  String get newTask => 'New task';

  @override
  String dayTasks(int n) => 'Tasks for the day ($n)';

  @override
  String get noTasksTitle => 'No tasks on this day';

  @override
  String get noTasksMessage => 'Tasks scheduled for this day appear here.';

  @override
  String get calendarLoadError => 'Could not load the calendar.';

  @override
  String get yearHint => 'Pick a month to see its days and plan tasks.';

  @override
  String get selectedLabel => 'selected';

  @override
  String dayNumber(int day) => 'Day $day';

  @override
  String taskCount(int n) => n == 1 ? '1 task' : '$n tasks';

  @override
  String get statusScheduled => 'Scheduled';

  @override
  String get statusTriggered => 'In progress';

  @override
  String get statusSnoozed => 'Snoozed';

  @override
  String get statusCompleted => 'Completed';

  @override
  String get statusDeclined => 'Declined';

  @override
  String get statusMissed => 'Missed';

  @override
  String get statusCancelled => 'Cancelled';

  @override
  String get priorityLow => 'Low';

  @override
  String get priorityMedium => 'Medium';

  @override
  String get priorityHigh => 'High';

  @override
  String get recurrenceNone => 'None';

  @override
  String get recurrenceDaily => 'Daily';

  @override
  String get recurrenceWeekly => 'Weekly';

  @override
  String get recurrenceCustom => 'Specific days';

  @override
  String get detailWhen => 'When';

  @override
  String get detailStatus => 'Status';

  @override
  String get detailPriority => 'Priority';

  @override
  String get detailRepeat => 'Repeats';

  @override
  String get detailTolerance => 'Tolerance';

  @override
  String get detailSnoozes => 'Snoozes';

  @override
  String get detailEditHint => 'To edit or delete, use the Tasks tab.';

  @override
  String get detailLoadError => 'Could not load the task.';

  @override
  String get photoTitle => 'Profile photo';

  @override
  String get photoCamera => 'Take a photo';

  @override
  String get photoGallery => 'Choose from gallery';

  @override
  String get photoRemove => 'Remove photo';

  @override
  String get photoChange => 'Change photo';

  @override
  String get photoFailed => 'Could not use that photo.';

  @override
  String get greetingMorning => 'Good morning';

  @override
  String get greetingAfternoon => 'Good afternoon';

  @override
  String get greetingEvening => 'Good evening';

  @override
  String get tasksTitle => 'Tasks';

  @override
  String get segmentToday => 'Today';

  @override
  String get segmentUpcoming => 'Upcoming';

  @override
  String get segmentCompleted => 'Completed';

  @override
  String get tasksLoadError => 'Could not load your tasks.';

  @override
  String get deleteTaskTitle => 'Delete task?';

  @override
  String deleteTaskMessage(String title) =>
      'The task "$title" and its pending alarms will no longer '
      'appear. Your history and score are kept.';

  @override
  String get actionDelete => 'Delete';

  @override
  String get actionEdit => 'Edit';

  @override
  String get deleteFailed => 'Could not delete.';

  @override
  String get emptyNoTasksTitle => 'No tasks yet';

  @override
  String get emptyNoTasksMessage =>
      'Create your first task to start organising your day.';

  @override
  String get emptyTodayTitle => 'No tasks for today';

  @override
  String get emptyTodayMessage => 'All caught up. Enjoy the rest of your day.';

  @override
  String get emptyUpcomingTitle => 'No upcoming tasks';

  @override
  String get emptyUpcomingMessage => 'Tasks for the coming days appear here.';

  @override
  String get emptyCompletedTitle => 'Nothing completed yet';

  @override
  String get emptyCompletedMessage => 'Tasks you finish appear here.';

  @override
  String get editTask => 'Edit task';

  @override
  String get formTitleLabel => 'Title';

  @override
  String get formTitleHint => 'What do you need to do?';

  @override
  String get formDescriptionLabel => 'Description (optional)';

  @override
  String get formDescriptionHint => 'Extra details';

  @override
  String outsideWindowWarning(String window) =>
      'Outside your day ($window). You can still save.';

  @override
  String get formRepeat => 'Repeat';

  @override
  String get formTitleRequired => 'Give the task a title.';

  @override
  String get formSaveFailed => 'Could not save the task.';

  @override
  String get formCreateFailed => 'Could not create the task.';

  @override
  String get formSaveChanges => 'Save changes';

  @override
  String get formSaveTask => 'Save task';

  @override
  String get homeLoadError => 'Could not load your Home.';

  @override
  String get updateFailed => 'Could not update.';

  @override
  String get homeProgressTitle => 'Today\'s progress';

  @override
  String homeProgressCaption(int done, int total) =>
      '$done of $total completed';

  @override
  String get homeNothingScheduled => 'Nothing scheduled for today.';

  @override
  String get actionSnooze => 'Snooze';

  @override
  String get actionComplete => 'Complete';

  @override
  String get homeAllDone => 'All caught up for now.';

  @override
  String get homeNext => 'Next';

  @override
  String get homeEmptyTodayMessage =>
      'Create a task in the Tasks tab to start organising your '
      'day.';

  @override
  String get bannerTitle => 'Alarms may not ring';

  @override
  String get bannerBoth =>
      'Turn on notifications and exact alarms so reminders ring '
      'on time.';

  @override
  String get bannerNotifications =>
      'Turn on notifications so reminders can appear.';

  @override
  String get bannerExact =>
      'Turn on exact alarms so reminders ring at the right '
      'time.';

  @override
  String get bannerOpenSettings => 'Open settings';

  @override
  String get progressTitle => 'My progress';

  @override
  String get periodWeek => 'Week';

  @override
  String get periodMonth => 'Month';

  @override
  String get progressLoadError => 'Could not load your progress.';

  @override
  String get trendTitle => 'Trend';

  @override
  String get trendLast7 => 'Last 7 days';

  @override
  String get trendLast30 => 'Last 30 days';

  @override
  String get objectiveHeading => 'OBJECTIVE';

  @override
  String get objectiveNone => 'No objective set yet.';

  @override
  String get objectiveHint => 'Set your objective in Profile.';

  @override
  String get completionHeading => 'COMPLETION RATE';

  @override
  String completionSemantics(int percent) => 'Completion rate $percent percent';

  @override
  String get completionNoData => 'Completion rate, no data';

  @override
  String get legendCompleted => 'Completed';

  @override
  String get legendSnoozed => 'Snoozed';

  @override
  String get legendNotFulfilled => 'Not completed';

  @override
  String get levelHeading => 'CURRENT LEVEL';

  @override
  String get levelBeginner => 'Beginner';

  @override
  String get levelConsistent => 'Consistent';

  @override
  String get levelDisciplined => 'Disciplined';

  @override
  String get levelElite => 'Elite';

  @override
  String pointsToNext(int points, String next) =>
      "$points ${points == 1 ? 'point' : 'points'} to go to $next";

  @override
  String get streakHeading => 'STREAK';

  @override
  String daysCount(int n) => n == 1 ? '1 day' : '$n days';

  @override
  String bestStreak(int n) => 'Best streak: ${daysCount(n)}';

  @override
  String get insightsPeriod => 'Month · last 30 days';

  @override
  String get insightsLoadError => 'Could not load your insights.';

  @override
  String get insightsSummaryHeading => 'OVERALL SUMMARY';

  @override
  String get insightsBestTimeHeading => 'BEST TIME TO BE PRODUCTIVE';

  @override
  String get insightsNoDataTitle => 'Not enough data yet';

  @override
  String get insightsNoDataMessage =>
      'Complete more tasks to find your best time.';

  @override
  String get insightsPeak => 'Productivity peak';

  @override
  String get insightsTopHeading => 'MOST COMPLETED TASKS';

  @override
  String get insightsTopEmpty => 'No completed tasks yet';

  @override
  String weekdayInitial(int weekday) => 'MTWTFSS'[weekday - 1];

  @override
  String get notificationBody => 'It is scheduled for now.';

  @override
  String get splashSlogan => 'Organize. Act. Advance.';

  @override
  String get welcomeTitle => 'Welcome to GuiaGo';

  @override
  String get welcomeSubtitle =>
      'It is not just remembering what you need to do.\n'
      'It is helping you actually do it.';

  @override
  String get welcomeStart => 'Get started';

  @override
  String get onboardingSaveFailed =>
      'Could not save your preferences. Please try again.';

  @override
  String get onboardingLoadFailed => 'Could not load your preferences.';

  @override
  String get onboardingBack => 'Back';

  @override
  String get onboardingFinish => 'Finish';

  @override
  String get onboardingContinue => 'Continue';

  @override
  String get stepProfileTitle => 'What should we call you?';

  @override
  String get stepProfileSubtitle =>
      'We will use this to personalise your experience.';

  @override
  String get stepProfileName => 'Name';

  @override
  String get stepProfileNameHint => 'Your name';

  @override
  String get stepObjectiveTitle => 'What is your main goal?';

  @override
  String get stepObjectiveSubtitle =>
      'E.g. study every day, train 4 times a week, organise '
      'work.';

  @override
  String get stepObjectiveLabel => 'Goal';

  @override
  String get stepObjectiveHint => 'What you want to achieve with GuiaGo';

  @override
  String get stepDayWindowTitle => 'What is your daily window?';

  @override
  String get stepDayWindowSubtitle =>
      'GuiaGo only schedules alarms within these hours.';

  @override
  String get stepDayWindowStart => 'Start';

  @override
  String get stepDayWindowEnd => 'End';

  @override
  String get stepNotificationsTitle => 'How do you want to be notified?';

  @override
  String get stepNotificationsSubtitle =>
      'You can change this later in settings.';

  @override
  String get stepNotificationsSwitch => 'Notifications';

  @override
  String get stepNotificationsSwitchHint => 'Task alarms and reminders';

  @override
  String get stepTtsSwitch => 'Voice reading (TTS)';

  @override
  String get stepTtsSwitchHint => 'GuiaGo reads the task aloud when it rings';

  @override
  String get stepDefaultsTitle => 'Default snooze and tolerance';

  @override
  String get stepDefaultsSubtitle =>
      'Used when a task does not set its own values. You can '
      'adjust per task later.';

  @override
  String get stepDefaultsSnooze => 'Default snooze';

  @override
  String get stepDefaultsTolerance => 'Default tolerance';

  @override
  String get alarmOpenFailed => 'Could not open the alarm.';

  @override
  String get alarmItsTimeFor => 'It is time for';

  @override
  String get alarmDone => 'Done';

  @override
  String alarmSnooze(int n) => 'Snooze $n min';

  @override
  String get alarmDecline => 'I will not do it';

  @override
  String alarmTolerance(int n) => 'Tolerance time: $n min';

  @override
  String get declineSheetTitle => 'Why will you not do this now?';

  @override
  String get declineNoTime => 'No time';

  @override
  String get declineNotAvailable => 'Not available';

  @override
  String get declineNoLongerNeeded => 'No longer needed';

  @override
  String get declineForgot => 'Forgot';

  @override
  String get declineOther => 'Other';

  @override
  String get placeholderTitle => 'Coming soon';

  @override
  String get placeholderMessage => 'This screen is being prepared.';

  @override
  String dayAndMonthUpper(DateTime date) =>
      '${monthName(date.month).toUpperCase()} ${date.day}';

  @override
  String get homeLegendCompleted => 'Completed';

  @override
  String get homeLegendSnoozed => 'Snoozed';

  @override
  String get homeLegendMissed => 'Not done';

  @override
  String get tasksSearchHint => 'Search tasks';

  @override
  String get tasksSearchClear => 'Clear search';

  @override
  String get tasksNoResultsTitle => 'No tasks found';

  @override
  String get tasksNoResultsMessage => 'Try another word.';

  @override
  String get calendarLegendPending => 'Pending';

  @override
  String get calendarLegendDone => 'Done';

  @override
  String get achievementsHeading => 'ACHIEVEMENTS';

  @override
  String achievementsSummary(int unlocked, int total) =>
      '$unlocked of $total unlocked';

  @override
  String get achievementsLoadError => 'Could not load the achievements.';

  @override
  String get achFirstTaskTitle => 'First step';

  @override
  String get achFirstTaskDesc => 'Complete your first task.';

  @override
  String get achTasks10Title => 'Getting going';

  @override
  String get achTasks10Desc => 'Complete 10 tasks.';

  @override
  String get achTasks50Title => 'Unstoppable';

  @override
  String get achTasks50Desc => 'Complete 50 tasks.';

  @override
  String get achTasks100Title => 'Centurion';

  @override
  String get achTasks100Desc => 'Complete 100 tasks.';

  @override
  String get achStreak3Title => 'Three in a row';

  @override
  String get achStreak3Desc => 'Reach a 3-day streak.';

  @override
  String get achStreak7Title => 'Perfect week';

  @override
  String get achStreak7Desc => 'Reach a 7-day streak.';

  @override
  String get achStreak30Title => 'Iron month';

  @override
  String get achStreak30Desc => 'Reach a 30-day streak.';

  @override
  String get achLevelDisciplinedTitle => 'Disciplined';

  @override
  String get achLevelDisciplinedDesc => 'Reach the Disciplined level.';

  @override
  String get achLevelEliteTitle => 'Elite';

  @override
  String get achLevelEliteDesc => 'Reach the Elite level.';

  @override
  String profileScorePoints(int n) => '$n points';

  @override
  String get profileStatLevel => 'Level';

  @override
  String get profileStatScore => 'Score';

  @override
  String get profileStatAchievements => 'Achievements';

  @override
  String get rowTestNotification => 'Test notification';

  @override
  String get testNotificationSent => 'Test notification sent.';

  @override
  String get testNotificationFailed => 'Could not send the test notification.';

  @override
  String get testNotificationDisabled => 'Turn notifications on to test.';

  @override
  String get rowAbout => 'About GuiaGo';

  @override
  String aboutVersion(String version) => 'Version $version';

  @override
  String get aboutDescription =>
      'A personal productivity app that works offline. Your '
      'tasks and preferences stay on your phone.';
}
