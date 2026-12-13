import '../../performance/domain/level.dart';
import '../domain/achievement.dart';

/// Pure rules: which achievements are unlocked for some numbers.
abstract final class AchievementEvaluator {
  static List<Achievement> evaluate(AchievementInputs inputs) {
    int measured(AchievementId id) => switch (id) {
          AchievementId.firstTask ||
          AchievementId.tasks10 ||
          AchievementId.tasks50 ||
          AchievementId.tasks100 =>
            inputs.completedTotal,
          AchievementId.streak3 ||
          AchievementId.streak7 ||
          AchievementId.streak30 =>
            inputs.longestStreak,
          AchievementId.levelDisciplined ||
          AchievementId.levelElite =>
            inputs.tier.rank,
        };

    return <Achievement>[
      for (final AchievementId id in AchievementId.values)
        Achievement(id: id, current: measured(id)),
    ];
  }

  static int unlockedCount(List<Achievement> achievements) =>
      achievements.where((Achievement a) => a.unlocked).length;
}
