import 'package:flutter/material.dart';

import '../../../../design_system/design_system.dart';
import '../../../../l10n/app_localizations.dart';
import 'task_create_selector_chip.dart';

/// The three lists of the Tasks tab.
enum TasksSegment {
  today('Hoje'),
  upcoming('Próximas'),
  completed('Concluídas');

  const TasksSegment(this.label);

  final String label;

  /// The segment's name in the language of [l10n].
  String localized(AppLocalizations l10n) => switch (this) {
        TasksSegment.today => l10n.segmentToday,
        TasksSegment.upcoming => l10n.segmentUpcoming,
        TasksSegment.completed => l10n.segmentCompleted,
      };
}

/// Pill selector for [TasksSegment], reusing the shared [SelectorChip]
/// look (same as the Dashboard period selector).
class TasksSegmentBar extends StatelessWidget {
  const TasksSegmentBar({
    required this.selected,
    required this.onSelected,
    super.key,
  });

  final TasksSegment selected;
  final ValueChanged<TasksSegment> onSelected;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.sm,
      children: <Widget>[
        for (final TasksSegment segment in TasksSegment.values)
          SelectorChip(
            label: segment.localized(context.l10n),
            isSelected: segment == selected,
            onTap: () => onSelected(segment),
          ),
      ],
    );
  }
}
