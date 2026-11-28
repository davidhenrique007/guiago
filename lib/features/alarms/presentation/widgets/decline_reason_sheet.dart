import 'package:flutter/material.dart';

import '../../../../design_system/design_system.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/decline_reason.dart';
import '../decline_reason_labels.dart';

/// Shows the "Não vou, porquê?" bottom sheet (master spec §24) and
/// returns the chosen [DeclineReason], or `null` if dismissed.
Future<DeclineReason?> showDeclineReasonSheet(BuildContext context) {
  return showModalBottomSheet<DeclineReason>(
    context: context,
    backgroundColor: AppColors.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.lg)),
    ),
    builder: (BuildContext context) => const _DeclineReasonSheetContent(),
  );
}

class _DeclineReasonSheetContent extends StatelessWidget {
  const _DeclineReasonSheetContent();

  @override
  Widget build(BuildContext context) {
    // Scrollable: on short screens (or landscape) five reasons do not fit
    // in the 9/16 of the height that a modal sheet may use.
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Text(
              context.l10n.declineSheetTitle,
              style: AppTypography.titleMedium,
            ),
            const SizedBox(height: AppSpacing.md),
            for (final DeclineReason reason in DeclineReason.values)
              ListTile(
                title: Text(
                  DeclineReasonLabels.localized(context.l10n, reason),
                  style: AppTypography.bodyLarge,
                ),
                onTap: () => Navigator.of(context).pop(reason),
              ),
          ],
        ),
      ),
    );
  }
}
