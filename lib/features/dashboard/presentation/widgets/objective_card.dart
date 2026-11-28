import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../design_system/design_system.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../onboarding/application/settings_controller.dart';
import '../../../onboarding/domain/settings.dart';

/// The user's main objective, on the Progresso tab. It follows the
/// objective set in onboarding and edited in the Perfil. (Objectives
/// linked to tasks and routines are post-MVP.)
class ObjectiveCard extends ConsumerWidget {
  const ObjectiveCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AsyncValue<Settings> settingsAsync = ref.watch(
      settingsControllerProvider,
    );

    // Pattern-matching, not `.when()` (see DashboardScreen). While the
    // settings load, or if they fail, the card simply is not shown.
    return switch (settingsAsync) {
      AsyncData<Settings>(:final value) =>
        _card(context, value.mainObjective.trim()),
      _ => const SizedBox.shrink(),
    };
  }

  Widget _card(BuildContext context, String objective) {
    final bool hasObjective = objective.isNotEmpty;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(context.l10n.objectiveHeading, style: AppTypography.label),
          const SizedBox(height: AppSpacing.sm),
          Text(
            hasObjective ? objective : context.l10n.objectiveNone,
            style: hasObjective
                ? AppTypography.titleMedium
                : AppTypography.bodyMedium,
          ),
          if (!hasObjective) ...<Widget>[
            const SizedBox(height: AppSpacing.xs),
            Text(
              context.l10n.objectiveHint,
              style: AppTypography.bodyMedium,
            ),
          ],
        ],
      ),
    );
  }
}
