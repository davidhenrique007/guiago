import 'package:flutter/material.dart';

import '../../../../design_system/design_system.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/dashboard_period.dart';
import '../../domain/dashboard_snapshot.dart';

/// Trend chart card: the daily completion-rate bars plus a caption
/// naming the period.
class DashboardTrendSection extends StatelessWidget {
  const DashboardTrendSection({required this.snapshot, super.key});

  final DashboardSnapshot snapshot;

  static String _caption(AppLocalizations l10n, DashboardPeriod period) =>
      switch (period) {
        DashboardPeriod.today => l10n.segmentToday,
        DashboardPeriod.week => l10n.trendLast7,
        DashboardPeriod.month => l10n.trendLast30,
      };

  @override
  Widget build(BuildContext context) {
    final List<double> values = snapshot.trend
        .map((point) => point.hasData ? point.completionRate : -1.0)
        .toList();

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(context.l10n.trendTitle, style: AppTypography.titleMedium),
          const SizedBox(height: AppSpacing.xs / 2),
          Text(
            _caption(context.l10n, snapshot.period),
            style: AppTypography.bodyMedium,
          ),
          const SizedBox(height: AppSpacing.md),
          AppTrendChart(values: values),
        ],
      ),
    );
  }
}
