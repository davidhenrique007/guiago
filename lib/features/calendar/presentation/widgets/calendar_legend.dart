import 'package:flutter/material.dart';

import '../../../../design_system/design_system.dart';
import '../../../../l10n/app_localizations.dart';

/// What the dots of the month grid mean.
class CalendarLegend extends StatelessWidget {
  const CalendarLegend({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        _Entry(color: AppColors.accent, label: l10n.calendarLegendPending),
        const SizedBox(width: AppSpacing.lg),
        _Entry(color: AppColors.success, label: l10n.calendarLegendDone),
      ],
    );
  }
}

class _Entry extends StatelessWidget {
  const _Entry({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: AppSpacing.xs),
        Text(label, style: AppTypography.label),
      ],
    );
  }
}
