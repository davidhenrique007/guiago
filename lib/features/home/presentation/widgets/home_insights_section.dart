import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../design_system/design_system.dart';
import '../../../dashboard/application/dashboard_controller.dart';
import '../../../dashboard/domain/dashboard_period.dart';
import '../../../dashboard/domain/dashboard_snapshot.dart';
import '../../../dashboard/presentation/widgets/dashboard_trend_section.dart';
import '../../../dashboard/presentation/widgets/progress_level_card.dart';
import '../../../dashboard/presentation/widgets/progress_streak_card.dart';

/// Streak, level and the last 7 days, taken from the same numbers as
/// the Progress tab. It only appears once they are loaded: while they
/// load, or if they fail, the Home simply does not show it (the tab
/// Progress shows the error and the retry).
class HomeInsightsSection extends ConsumerWidget {
  const HomeInsightsSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AsyncValue<DashboardSnapshot> snapshotAsync = ref.watch(
      dashboardControllerProvider(DashboardPeriod.week),
    );
    return switch (snapshotAsync) {
      AsyncData<DashboardSnapshot>(:final value) => Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            ProgressStreakCard(snapshot: value),
            const SizedBox(height: AppSpacing.md),
            ProgressLevelCard(snapshot: value),
            const SizedBox(height: AppSpacing.md),
            DashboardTrendSection(snapshot: value),
          ],
        ),
      _ => const SizedBox.shrink(),
    };
  }
}
