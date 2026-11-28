import '../../../l10n/app_localizations.dart';
import '../domain/level.dart';

/// Portuguese display names of the level tiers, shared by every
/// screen that shows a level.
extension LevelTierLabel on LevelTier {
  String get label => switch (this) {
        LevelTier.beginner => 'Iniciante',
        LevelTier.consistent => 'Consistente',
        LevelTier.disciplined => 'Disciplinado',
        LevelTier.elite => 'Elite',
      };
}

/// The tier names in the language of an [AppLocalizations].
abstract final class LevelTierNames {
  static String localized(AppLocalizations l10n, LevelTier tier) =>
      switch (tier) {
        LevelTier.beginner => l10n.levelBeginner,
        LevelTier.consistent => l10n.levelConsistent,
        LevelTier.disciplined => l10n.levelDisciplined,
        LevelTier.elite => l10n.levelElite,
      };
}
