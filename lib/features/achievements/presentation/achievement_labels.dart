import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../domain/achievement.dart';

/// Title and description of each achievement, in the app's language.
abstract final class AchievementLabels {
  static String title(AppLocalizations l10n, AchievementId id) => switch (id) {
        AchievementId.firstTask => l10n.achFirstTaskTitle,
        AchievementId.tasks10 => l10n.achTasks10Title,
        AchievementId.tasks50 => l10n.achTasks50Title,
        AchievementId.tasks100 => l10n.achTasks100Title,
        AchievementId.streak3 => l10n.achStreak3Title,
        AchievementId.streak7 => l10n.achStreak7Title,
        AchievementId.streak30 => l10n.achStreak30Title,
        AchievementId.levelDisciplined => l10n.achLevelDisciplinedTitle,
        AchievementId.levelElite => l10n.achLevelEliteTitle,
      };

  static String description(AppLocalizations l10n, AchievementId id) =>
      switch (id) {
        AchievementId.firstTask => l10n.achFirstTaskDesc,
        AchievementId.tasks10 => l10n.achTasks10Desc,
        AchievementId.tasks50 => l10n.achTasks50Desc,
        AchievementId.tasks100 => l10n.achTasks100Desc,
        AchievementId.streak3 => l10n.achStreak3Desc,
        AchievementId.streak7 => l10n.achStreak7Desc,
        AchievementId.streak30 => l10n.achStreak30Desc,
        AchievementId.levelDisciplined => l10n.achLevelDisciplinedDesc,
        AchievementId.levelElite => l10n.achLevelEliteDesc,
      };

  static IconData iconFor(AchievementId id) => switch (id) {
        AchievementId.firstTask => Icons.flag_outlined,
        AchievementId.tasks10 ||
        AchievementId.tasks50 ||
        AchievementId.tasks100 =>
          Icons.check_circle_outline,
        AchievementId.streak3 ||
        AchievementId.streak7 ||
        AchievementId.streak30 =>
          Icons.local_fire_department_outlined,
        AchievementId.levelDisciplined ||
        AchievementId.levelElite =>
          Icons.workspace_premium_outlined,
      };
}
