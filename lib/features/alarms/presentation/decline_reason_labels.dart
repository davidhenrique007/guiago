import '../../../l10n/app_localizations.dart';
import '../domain/decline_reason.dart';

/// The decline reasons in the language of the app. The Portuguese
/// `DeclineReason.label` (domain) stays as the spec wording.
abstract final class DeclineReasonLabels {
  static String localized(AppLocalizations l10n, DeclineReason reason) =>
      switch (reason) {
        DeclineReason.noTime => l10n.declineNoTime,
        DeclineReason.notAvailable => l10n.declineNotAvailable,
        DeclineReason.noLongerNeeded => l10n.declineNoLongerNeeded,
        DeclineReason.forgot => l10n.declineForgot,
        DeclineReason.other => l10n.declineOther,
      };
}
