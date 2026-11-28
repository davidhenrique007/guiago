import 'package:flutter/material.dart';

import '../../../../design_system/design_system.dart';
import '../../../../l10n/app_localizations.dart';
import 'tasks_segment_bar.dart';

/// Empty state of one Tasks segment. When the user has no task at all
/// (a brand-new app) the "Hoje" segment invites them to create the
/// first one — this tab is the only place where tasks are created.
class TasksEmptyState extends StatelessWidget {
  const TasksEmptyState({
    required this.segment,
    required this.hasAnyTask,
    required this.onCreate,
    super.key,
  });

  final TasksSegment segment;

  /// True when at least one list has content, i.e. the user is not new.
  final bool hasAnyTask;
  final VoidCallback onCreate;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    if (!hasAnyTask) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          AppEmptyState(
            title: l10n.emptyNoTasksTitle,
            message: l10n.emptyNoTasksMessage,
            icon: Icons.checklist_rtl_outlined,
          ),
          SizedBox(
            width: 260,
            child: AppButton(label: l10n.newTask, onPressed: onCreate),
          ),
        ],
      );
    }
    return switch (segment) {
      TasksSegment.today => AppEmptyState(
          title: l10n.emptyTodayTitle,
          message: l10n.emptyTodayMessage,
          icon: Icons.event_available_outlined,
        ),
      TasksSegment.upcoming => AppEmptyState(
          title: l10n.emptyUpcomingTitle,
          message: l10n.emptyUpcomingMessage,
          icon: Icons.upcoming_outlined,
        ),
      TasksSegment.completed => AppEmptyState(
          title: l10n.emptyCompletedTitle,
          message: l10n.emptyCompletedMessage,
          icon: Icons.task_alt_outlined,
        ),
    };
  }
}
