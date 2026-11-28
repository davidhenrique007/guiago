import '../../../l10n/app_localizations.dart';
import '../domain/occurrence_status.dart';
import '../domain/recurrence_rule.dart';
import '../domain/task_priority.dart';

/// Names of task statuses, priorities and recurrences in the language
/// of an [AppLocalizations], shared by every screen that shows them.
abstract final class TaskLabels {
  static String status(AppLocalizations l10n, OccurrenceStatus status) =>
      switch (status) {
        OccurrenceStatus.scheduled => l10n.statusScheduled,
        OccurrenceStatus.triggered => l10n.statusTriggered,
        OccurrenceStatus.snoozed => l10n.statusSnoozed,
        OccurrenceStatus.completed => l10n.statusCompleted,
        OccurrenceStatus.declined => l10n.statusDeclined,
        OccurrenceStatus.missed => l10n.statusMissed,
        OccurrenceStatus.cancelled => l10n.statusCancelled,
      };

  static String priority(AppLocalizations l10n, TaskPriority priority) =>
      switch (priority) {
        TaskPriority.low => l10n.priorityLow,
        TaskPriority.medium => l10n.priorityMedium,
        TaskPriority.high => l10n.priorityHigh,
      };

  static String recurrence(AppLocalizations l10n, RecurrenceRule rule) =>
      switch (rule) {
        RecurrenceNone() => l10n.recurrenceNone,
        RecurrenceDaily() => l10n.recurrenceDaily,
        RecurrenceWeekly() => l10n.recurrenceWeekly,
        RecurrenceCustomDays() => l10n.recurrenceCustom,
      };
}
