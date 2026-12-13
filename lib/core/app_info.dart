/// What the app says about itself ("Sobre o GuiaGo").
///
/// The version is a constant, not read at run time, so the app needs no
/// extra plugin for it. `test/core/app_info_test.dart` fails if it
/// stops matching `pubspec.yaml`.
abstract final class AppInfo {
  static const String name = 'GuiaGo';

  /// `version: x.y.z+build` of pubspec.yaml, without the build number.
  static const String version = '0.1.0';

  static const String build = '1';

  /// "0.1.0 (1)"
  static String get fullVersion => '$version ($build)';
}
