import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/result/result.dart';
import '../data/achievements_providers.dart';
import '../domain/achievement.dart';

/// The achievements, loaded once and reloaded with the other task views
/// (`refreshTaskViews`).
class AchievementsController extends AsyncNotifier<List<Achievement>> {
  @override
  Future<List<Achievement>> build() async {
    final Result<List<Achievement>> result =
        await ref.read(achievementsServiceProvider).load();
    return switch (result) {
      Success<List<Achievement>>(:final value) => value,
      Fail<List<Achievement>>(:final failure) =>
        throw StateError(failure.message),
    };
  }

  void refresh() => ref.invalidateSelf();
}

final achievementsControllerProvider =
    AsyncNotifierProvider<AchievementsController, List<Achievement>>(
  AchievementsController.new,
);
