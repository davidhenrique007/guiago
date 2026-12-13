// Hand-written localisations (no code generation): see ADR-015.
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

import 'app_localizations_en.dart';
import 'app_localizations_pt.dart';

/// Every user-visible text that has been moved out of the widgets.
/// Portuguese is the reference language; English mirrors it. Screens
/// get it with `context.l10n`, which falls back to Portuguese when no
/// localisation is installed (e.g. a widget test with a bare
/// `MaterialApp`).
abstract class AppLocalizations {
  const AppLocalizations(this.locale);

  final Locale locale;

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  static const List<Locale> supportedLocales = <Locale>[
    Locale('pt'),
    Locale('en'),
  ];

  /// The localisation for [locale]; anything but English is Portuguese.
  static AppLocalizations forLocale(Locale locale) =>
      locale.languageCode == 'en'
          ? const AppLocalizationsEn()
          : const AppLocalizationsPt();

  static AppLocalizations? maybeOf(BuildContext context) =>
      Localizations.of<AppLocalizations>(context, AppLocalizations);

  /// Capitalised full weekday name; [weekday] is `DateTime.weekday`
  /// (1 = Monday).
  String weekdayName(int weekday);

  /// Short weekday name; [weekday] is `DateTime.weekday`.
  String weekdayShort(int weekday);

  /// Capitalised month name; [month] is 1..12.
  String monthName(int month);

  /// "Quinta-feira, 14 de agosto" / "Thursday, August 14".
  String longDate(DateTime date);

  String get navHome;

  String get navTasks;

  String get navCalendar;

  String get navProgress;

  String get navProfile;

  String get commonSave;

  String get commonSaveFailed;

  String minutes(int n);

  String get profileTitle;

  String get profileInsightsTitle;

  String get profileInsightsSubtitle;

  String get profileLoadError;

  String get profileEditTitle;

  String get profileNoName;

  String get profileNoObjective;

  String get fieldName;

  String get fieldObjective;

  String get nameRequired;

  String get sectionNotifications;

  String get sectionAppearance;

  String get sectionLanguage;

  String get sectionOther;

  String get rowNotifications;

  String get stateEnabled;

  String get stateDisabled;

  String get rowSound;

  String get rowVibration;

  String get vibrationOn;

  String get vibrationOff;

  String get rowSnooze;

  String get rowTolerance;

  String get rowTheme;

  String get rowLanguage;

  String get rowTts;

  String get ttsOn;

  String get ttsOff;

  String get rowDayStart;

  String get rowDayEnd;

  String get dayEndBeforeStart;

  String get soundSoft;

  String get soundAlert;

  String get soundWake;

  String get soundSystem;

  String get soundNone;

  String soundPreview(String name);

  String get themeSystem;

  String get themeLight;

  String get themeDark;

  String get calendarTitle;

  String get viewDay;

  String get viewMonth;

  String get viewYear;

  String get previousDay;

  String get nextDay;

  String get previousMonth;

  String get nextMonth;

  String get previousYear;

  String get nextYear;

  String yourDay(String window);

  String get outsideYourDay;

  String get newTask;

  String dayTasks(int n);

  String get noTasksTitle;

  String get noTasksMessage;

  String get calendarLoadError;

  String get yearHint;

  String get selectedLabel;

  String dayNumber(int day);

  String taskCount(int n);

  String get statusScheduled;

  String get statusTriggered;

  String get statusSnoozed;

  String get statusCompleted;

  String get statusDeclined;

  String get statusMissed;

  String get statusCancelled;

  String get priorityLow;

  String get priorityMedium;

  String get priorityHigh;

  String get recurrenceNone;

  String get recurrenceDaily;

  String get recurrenceWeekly;

  String get recurrenceCustom;

  String get detailWhen;

  String get detailStatus;

  String get detailPriority;

  String get detailRepeat;

  String get detailTolerance;

  String get detailSnoozes;

  String get detailEditHint;

  String get detailLoadError;

  String get photoTitle;

  String get photoCamera;

  String get photoGallery;

  String get photoRemove;

  String get photoChange;

  String get photoFailed;

  String get greetingMorning;

  String get greetingAfternoon;

  String get greetingEvening;

  String get tasksTitle;

  String get segmentToday;

  String get segmentUpcoming;

  String get segmentCompleted;

  String get tasksLoadError;

  String get deleteTaskTitle;

  String deleteTaskMessage(String title);

  String get actionDelete;

  String get actionEdit;

  String get deleteFailed;

  String get emptyNoTasksTitle;

  String get emptyNoTasksMessage;

  String get emptyTodayTitle;

  String get emptyTodayMessage;

  String get emptyUpcomingTitle;

  String get emptyUpcomingMessage;

  String get emptyCompletedTitle;

  String get emptyCompletedMessage;

  String get editTask;

  String get formTitleLabel;

  String get formTitleHint;

  String get formDescriptionLabel;

  String get formDescriptionHint;

  String outsideWindowWarning(String window);

  String get formRepeat;

  String get formTitleRequired;

  String get formSaveFailed;

  String get formCreateFailed;

  String get formSaveChanges;

  String get formSaveTask;

  String get homeLoadError;

  String get updateFailed;

  String get homeProgressTitle;

  String homeProgressCaption(int done, int total);

  String get homeNothingScheduled;

  String get actionSnooze;

  String get actionComplete;

  String get homeAllDone;

  String get homeNext;

  String get homeEmptyTodayMessage;

  String get bannerTitle;

  String get bannerBoth;

  String get bannerNotifications;

  String get bannerExact;

  String get bannerOpenSettings;

  String get progressTitle;

  String get periodWeek;

  String get periodMonth;

  String get progressLoadError;

  String get trendTitle;

  String get trendLast7;

  String get trendLast30;

  String get objectiveHeading;

  String get objectiveNone;

  String get objectiveHint;

  String get completionHeading;

  String completionSemantics(int percent);

  String get completionNoData;

  String get legendCompleted;

  String get legendSnoozed;

  String get legendNotFulfilled;

  String get levelHeading;

  String get levelBeginner;

  String get levelConsistent;

  String get levelDisciplined;

  String get levelElite;

  String pointsToNext(int points, String next);

  String get streakHeading;

  String daysCount(int n);

  String bestStreak(int n);

  String get insightsPeriod;

  String get insightsLoadError;

  String get insightsSummaryHeading;

  String get insightsBestTimeHeading;

  String get insightsNoDataTitle;

  String get insightsNoDataMessage;

  String get insightsPeak;

  String get insightsTopHeading;

  String get insightsTopEmpty;

  /// One-letter weekday for the weekday toggles; [weekday] 1 = Monday.
  String weekdayInitial(int weekday);

  String get notificationBody;

  String get splashSlogan;

  String get welcomeTitle;

  String get welcomeSubtitle;

  String get welcomeStart;

  String get onboardingSaveFailed;

  String get onboardingLoadFailed;

  String get onboardingBack;

  String get onboardingFinish;

  String get onboardingContinue;

  String get stepProfileTitle;

  String get stepProfileSubtitle;

  String get stepProfileName;

  String get stepProfileNameHint;

  String get stepObjectiveTitle;

  String get stepObjectiveSubtitle;

  String get stepObjectiveLabel;

  String get stepObjectiveHint;

  String get stepDayWindowTitle;

  String get stepDayWindowSubtitle;

  String get stepDayWindowStart;

  String get stepDayWindowEnd;

  String get stepNotificationsTitle;

  String get stepNotificationsSubtitle;

  String get stepNotificationsSwitch;

  String get stepNotificationsSwitchHint;

  String get stepTtsSwitch;

  String get stepTtsSwitchHint;

  String get stepDefaultsTitle;

  String get stepDefaultsSubtitle;

  String get stepDefaultsSnooze;

  String get stepDefaultsTolerance;

  String get alarmOpenFailed;

  String get alarmItsTimeFor;

  String get alarmDone;

  String alarmSnooze(int n);

  String get alarmDecline;

  String alarmTolerance(int n);

  String get declineSheetTitle;

  String get declineNoTime;

  String get declineNotAvailable;

  String get declineNoLongerNeeded;

  String get declineForgot;

  String get declineOther;

  String get placeholderTitle;

  String get placeholderMessage;

  /// "14 DE AGOSTO" / "AUGUST 14" (alarm screen).
  String dayAndMonthUpper(DateTime date);

  String get homeLegendCompleted;

  String get homeLegendSnoozed;

  String get homeLegendMissed;

  String get tasksSearchHint;

  String get tasksSearchClear;

  String get tasksNoResultsTitle;

  String get tasksNoResultsMessage;

  String get calendarLegendPending;

  String get calendarLegendDone;

  String get achievementsHeading;

  String achievementsSummary(int unlocked, int total);

  String get achievementsLoadError;

  String get achFirstTaskTitle;

  String get achFirstTaskDesc;

  String get achTasks10Title;

  String get achTasks10Desc;

  String get achTasks50Title;

  String get achTasks50Desc;

  String get achTasks100Title;

  String get achTasks100Desc;

  String get achStreak3Title;

  String get achStreak3Desc;

  String get achStreak7Title;

  String get achStreak7Desc;

  String get achStreak30Title;

  String get achStreak30Desc;

  String get achLevelDisciplinedTitle;

  String get achLevelDisciplinedDesc;

  String get achLevelEliteTitle;

  String get achLevelEliteDesc;

  String profileScorePoints(int n);

  String get profileStatLevel;

  String get profileStatScore;

  String get profileStatAchievements;

  String get rowTestNotification;

  String get testNotificationSent;

  String get testNotificationFailed;

  String get testNotificationDisabled;

  String get rowAbout;

  String aboutVersion(String version);

  String get aboutDescription;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) =>
      locale.languageCode == 'pt' || locale.languageCode == 'en';

  @override
  Future<AppLocalizations> load(Locale locale) =>
      SynchronousFuture<AppLocalizations>(AppLocalizations.forLocale(locale));

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

/// `context.l10n`: the installed localisation, or Portuguese when there
/// is none.
extension AppLocalizationsContext on BuildContext {
  AppLocalizations get l10n =>
      AppLocalizations.maybeOf(this) ?? const AppLocalizationsPt();
}
