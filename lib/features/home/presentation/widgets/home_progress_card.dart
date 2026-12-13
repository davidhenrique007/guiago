import 'package:flutter/material.dart';

import '../../../../design_system/design_system.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/home_snapshot.dart';

/// Today's progress: a ring with the percentage, a legend (done,
/// snoozed, not done) and the "X de Y concluídas" caption.
///
/// The percentage is `completed / scheduled today` (see
/// `HomeSnapshot.progress`): snoozed and not-done tasks count in the
/// total but not as done.
class HomeProgressCard extends StatelessWidget {
  const HomeProgressCard({required this.snapshot, super.key});

  final HomeSnapshot snapshot;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(l10n.homeProgressTitle, style: AppTypography.titleMedium),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: <Widget>[
              AppProgressRing(value: snapshot.progress),
              const SizedBox(width: AppSpacing.lg),
              Expanded(
                child: Column(
                  children: <Widget>[
                    _LegendRow(
                      color: AppColors.primary,
                      label: l10n.homeLegendCompleted,
                      count: snapshot.completedCount,
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    _LegendRow(
                      color: AppColors.accent,
                      label: l10n.homeLegendSnoozed,
                      count: snapshot.snoozedCount,
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    _LegendRow(
                      color: AppColors.error,
                      label: l10n.homeLegendMissed,
                      count: snapshot.notFulfilledCount,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            snapshot.hasTasksToday
                ? l10n.homeProgressCaption(
                    snapshot.completedCount,
                    snapshot.totalCount,
                  )
                : l10n.homeNothingScheduled,
            style: AppTypography.bodyMedium,
          ),
        ],
      ),
    );
  }
}

class _LegendRow extends StatelessWidget {
  const _LegendRow({
    required this.color,
    required this.label,
    required this.count,
  });

  final Color color;
  final String label;
  final int count;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: AppSpacing.sm),
        Expanded(child: Text(label, style: AppTypography.bodyMedium)),
        Text('$count', style: AppTypography.titleMedium),
      ],
    );
  }
}
