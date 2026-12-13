import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../performance/data/performance_providers.dart';
import '../../tasks/data/task_providers.dart';
import '../application/achievements_service.dart';

final Provider<AchievementsService> achievementsServiceProvider =
    Provider<AchievementsService>((ref) {
  return AchievementsService(
    occurrenceRepository: ref.watch(taskOccurrenceRepositoryProvider),
    levelRepository: ref.watch(levelRepositoryProvider),
    streakRepository: ref.watch(streakRepositoryProvider),
  );
});
