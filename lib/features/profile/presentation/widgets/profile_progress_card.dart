import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../design_system/design_system.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../achievements/application/achievement_evaluator.dart';
import '../../../achievements/application/achievements_controller.dart';
import '../../../achievements/domain/achievement.dart';
import '../../../dashboard/application/dashboard_controller.dart';
import '../../../dashboard/domain/dashboard_period.dart';
import '../../../dashboard/domain/dashboard_snapshot.dart';
import '../../../performance/domain/level.dart';
import '../../../performance/presentation/level_tier_label.dart';

/// Level, score and achievements at a glance, at the top of the
/// Profile. Each number appears as soon as it is loaded; one that fails
/// shows "—" (the Progress tab has the full detail and the retry).
class ProfileProgressCard extends ConsumerWidget {
  const ProfileProgressCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppLocalizations l10n = context.l10n;
    final AsyncValue<DashboardSnapshot> dashboard = ref.watch(
      dashboardControllerProvider(DashboardPeriod.week),
    );
    final AsyncValue<List<Achievement>> achievements = ref.watch(
      achievementsControllerProvider,
    );

    final String level = switch (dashboard) {
      AsyncData<DashboardSnapshot>(:final value) => LevelTierNames.localized(
          l10n,
          value.level?.tier ?? LevelTier.beginner,
        ),
      _ => '—',
    };
    final String score = switch (dashboard) {
      AsyncData<DashboardSnapshot>(:final value) =>
        l10n.profileScorePoints(value.score.total),
      _ => '—',
    };
    final String unlocked = switch (achievements) {
      AsyncData<List<Achievement>>(:final value) =>
        '${AchievementEvaluator.unlockedCount(value)}/${value.length}',
      _ => '—',
    };

    return AppCard(
      child: Row(
        children: <Widget>[
          _Stat(
            icon: Icons.workspace_premium_outlined,
            label: l10n.profileStatLevel,
            value: level,
          ),
          _Stat(
            icon: Icons.stars_outlined,
            label: l10n.profileStatScore,
            value: score,
          ),
          _Stat(
            icon: Icons.emoji_events_outlined,
            label: l10n.profileStatAchievements,
            value: unlocked,
          ),
        ],
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.icon, required this.label, required this.value});

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: <Widget>[
          Icon(icon, color: AppColors.primary, size: 24),
          const SizedBox(height: AppSpacing.xs),
          Text(
            value,
            textAlign: TextAlign.center,
            style: AppTypography.titleMedium,
          ),
          const SizedBox(height: 2),
          Text(
            label,
            textAlign: TextAlign.center,
            style: AppTypography.label,
          ),
        ],
      ),
    );
  }
}
