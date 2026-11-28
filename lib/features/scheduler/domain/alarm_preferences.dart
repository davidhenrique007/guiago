import 'notification_sound.dart';

/// What the user chose about how alarms reach them.
class AlarmPreferences {
  const AlarmPreferences({
    required this.notificationsEnabled,
    required this.sound,
    required this.vibrationEnabled,
    this.languageCode = 'pt',
  });

  /// Used when the settings cannot be read: behave as before the
  /// preferences existed.
  static const AlarmPreferences fallback = AlarmPreferences(
    notificationsEnabled: true,
    sound: NotificationSound.system,
    vibrationEnabled: true,
  );

  final bool notificationsEnabled;
  final NotificationSound sound;
  final bool vibrationEnabled;

  /// Language of the texts the system shows or speaks on its own
  /// (notification body, voice): 'pt' or 'en'.
  final String languageCode;
}

/// Where the notification service reads the preferences from, at the
/// moment it schedules. Keeps the infrastructure layer free of the
/// settings feature.
abstract interface class AlarmPreferencesSource {
  Future<AlarmPreferences> current();
}
