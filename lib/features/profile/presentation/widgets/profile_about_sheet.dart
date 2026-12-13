import 'package:flutter/material.dart';

import '../../../../core/app_info.dart';
import '../../../../design_system/design_system.dart';
import '../../../../l10n/app_localizations.dart';

/// "Sobre o GuiaGo": name, slogan, version and what the app is.
abstract final class ProfileAboutSheet {
  static Future<void> show(BuildContext context) {
    return AppBottomSheet.show<void>(
      context,
      title: context.l10n.rowAbout,
      child: const _AboutContent(),
    );
  }
}

class _AboutContent extends StatelessWidget {
  const _AboutContent();

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(AppInfo.name, style: AppTypography.displayLarge),
        const SizedBox(height: AppSpacing.xs),
        Text(l10n.splashSlogan, style: AppTypography.bodyLarge),
        const SizedBox(height: AppSpacing.md),
        Text(
          l10n.aboutVersion(AppInfo.fullVersion),
          style: AppTypography.mono.copyWith(color: AppColors.primary),
        ),
        const SizedBox(height: AppSpacing.md),
        Text(l10n.aboutDescription, style: AppTypography.bodyMedium),
        const SizedBox(height: AppSpacing.lg),
      ],
    );
  }
}
