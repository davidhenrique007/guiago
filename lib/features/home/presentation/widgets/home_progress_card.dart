import 'package:flutter/material.dart';

import '../../../../design_system/design_system.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/home_snapshot.dart';

/// Today's progress bar + "X de Y concluídas" caption.
class HomeProgressCard extends StatelessWidget {
  const HomeProgressCard({required this.snapshot, super.key});

  final HomeSnapshot snapshot;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            context.l10n.homeProgressTitle,
            style: AppTypography.titleMedium,
          ),
          const SizedBox(height: AppSpacing.sm),
          AppProgress(value: snapshot.progress),
          const SizedBox(height: AppSpacing.xs),
          Text(
            snapshot.hasTasksToday
                ? context.l10n.homeProgressCaption(
                    snapshot.completedCount,
                    snapshot.totalCount,
                  )
                : context.l10n.homeNothingScheduled,
            style: AppTypography.bodyMedium,
          ),
        ],
      ),
    );
  }
}
