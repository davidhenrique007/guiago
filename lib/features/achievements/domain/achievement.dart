import '../../performance/domain/level.dart';

/// The achievements of GuiaGo. They are not stored: each one is worked
/// out from numbers the app already keeps (completed tasks, the best
/// streak and the level), so they can never disagree with Progress.
enum AchievementId {
  firstTask(target: 1),
  tasks10(target: 10),
  tasks50(target: 50),
  tasks100(target: 100),
  streak3(target: 3),
  streak7(target: 7),
  streak30(target: 30),
  levelDisciplined(target: 2),
  levelElite(target: 3);

  const AchievementId({required this.target});

  /// The value of the measured number that unlocks it: tasks completed,
  /// days of streak, or the level's rank.
  final int target;
}

/// One achievement and how far the user is from it.
class Achievement {
  const Achievement({
    required this.id,
    required this.current,
  });

  final AchievementId id;

  /// The measured number now (it may be above [AchievementId.target]).
  final int current;

  bool get unlocked => current >= id.target;

  /// 0.0–1.0 towards unlocking.
  double get progress =>
      unlocked ? 1 : (current / id.target).clamp(0.0, 1.0).toDouble();
}

/// The numbers the achievements are measured against.
class AchievementInputs {
  const AchievementInputs({
    required this.completedTotal,
    required this.longestStreak,
    required this.tier,
  });

  static const AchievementInputs empty = AchievementInputs(
    completedTotal: 0,
    longestStreak: 0,
    tier: LevelTier.beginner,
  );

  /// Tasks completed, all time.
  final int completedTotal;
  final int longestStreak;
  final LevelTier tier;
}
