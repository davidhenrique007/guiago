import '../../../core/result/result.dart';
import '../../performance/domain/level.dart';
import '../../performance/domain/level_repository.dart';
import '../../performance/domain/streak_repository.dart';
import '../../performance/domain/streak_status.dart';
import '../../tasks/domain/occurrence_status.dart';
import '../../tasks/domain/task_occurrence.dart';
import '../../tasks/domain/task_occurrence_repository.dart';
import '../domain/achievement.dart';
import 'achievement_evaluator.dart';

/// Reads the numbers and evaluates the achievements. Read-only.
class AchievementsService {
  AchievementsService({
    required TaskOccurrenceRepository occurrenceRepository,
    required LevelRepository levelRepository,
    required StreakRepository streakRepository,
  })  : _occurrences = occurrenceRepository,
        _levels = levelRepository,
        _streaks = streakRepository;

  final TaskOccurrenceRepository _occurrences;
  final LevelRepository _levels;
  final StreakRepository _streaks;

  Future<Result<List<Achievement>>> load() async {
    final Result<List<TaskOccurrence>> all = await _occurrences
        .getOccurrencesInRange(DateTime(2000), DateTime(2200));
    if (all.isFailure) return Fail<List<Achievement>>(all.failureOrNull!);

    final Result<LevelStatus?> level = await _levels.getLatest();
    if (level.isFailure) return Fail<List<Achievement>>(level.failureOrNull!);

    final Result<StreakStatus?> streak = await _streaks.getStatus();
    if (streak.isFailure) {
      return Fail<List<Achievement>>(streak.failureOrNull!);
    }

    final int completed = all.valueOrNull!
        .where((TaskOccurrence o) => o.status == OccurrenceStatus.completed)
        .length;

    return Success<List<Achievement>>(
      AchievementEvaluator.evaluate(
        AchievementInputs(
          completedTotal: completed,
          longestStreak: streak.valueOrNull?.longestStreak ?? 0,
          tier: level.valueOrNull?.tier ?? LevelTier.beginner,
        ),
      ),
    );
  }
}
