import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../design_system/design_system.dart';
import '../../../../l10n/app_localizations.dart';
import '../../application/achievement_evaluator.dart';
import '../../application/achievements_controller.dart';
import '../../domain/achievement.dart';
import '../achievement_labels.dart';

/// The achievements of the user: a count and one badge each. Unlocked
/// ones are lit; the others show how far away they are.
class AchievementsCard extends ConsumerWidget {
  const AchievementsCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return switch (ref.watch(achievementsControllerProvider)) {
      AsyncData<List<Achievement>>(:final value) =>
        AchievementsView(achievements: value),
      AsyncError<List<Achievement>>() => AppCard(
          child: Text(
            context.l10n.achievementsLoadError,
            style: AppTypography.bodyMedium,
          ),
        ),
      _ => const AppCard(child: AppLoadingState()),
    };
  }
}

/// The card for already-loaded [achievements] (also what the tests pump).
class AchievementsView extends StatelessWidget {
  const AchievementsView({required this.achievements, super.key});

  final List<Achievement> achievements;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    final int unlocked = AchievementEvaluator.unlockedCount(achievements);

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(l10n.achievementsHeading, style: AppTypography.label),
          const SizedBox(height: AppSpacing.xs),
          Text(
            l10n.achievementsSummary(unlocked, achievements.length),
            style: AppTypography.titleMedium,
          ),
          const SizedBox(height: AppSpacing.md),
          for (final Achievement a in achievements) ...<Widget>[
            _AchievementRow(achievement: a),
            const SizedBox(height: AppSpacing.sm),
          ],
        ],
      ),
    );
  }
}

class _AchievementRow extends StatelessWidget {
  const _AchievementRow({required this.achievement});

  final Achievement achievement;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    final bool unlocked = achievement.unlocked;
    final Color color = unlocked ? AppColors.primary : AppColors.textTertiary;

    return Row(
      children: <Widget>[
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: color.withValues(alpha: unlocked ? 0.16 : 0.1),
            border: Border.all(color: color),
          ),
          child: Icon(
            AchievementLabels.iconFor(achievement.id),
            color: color,
            size: 22,
          ),
        ),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                AchievementLabels.title(l10n, achievement.id),
                style: AppTypography.bodyLarge.copyWith(
                  color: unlocked
                      ? AppColors.textPrimary
                      : AppColors.textSecondary,
                ),
              ),
              Text(
                AchievementLabels.description(l10n, achievement.id),
                style: AppTypography.bodyMedium,
              ),
              if (!unlocked) ...<Widget>[
                const SizedBox(height: AppSpacing.xs),
                AppProgress(value: achievement.progress),
              ],
            ],
          ),
        ),
        if (unlocked)
          Icon(Icons.check_circle, color: AppColors.primary, size: 20),
      ],
    );
  }
}
