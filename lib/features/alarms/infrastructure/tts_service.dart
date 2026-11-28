import 'package:flutter_tts/flutter_tts.dart';

import '../../../core/errors/failures.dart';
import '../../../core/result/result.dart';
import '../domain/tts_speaker.dart';

/// Thin wrapper around `flutter_tts` — reads the task aloud when an
/// alarm rings (master spec §4/§24: TTS is part of the alarm
/// experience). The only file that imports `flutter_tts`.
class TtsService implements TtsSpeaker {
  TtsService({FlutterTts? tts, Future<String> Function()? languageCode})
      : _tts = tts ?? FlutterTts(),
        _languageCode = languageCode;

  final FlutterTts _tts;

  /// Reads the app language ('pt' / 'en') at the moment of speaking.
  final Future<String> Function()? _languageCode;

  /// The TTS voice locale that goes with an app language code.
  static String voiceLocale(String languageCode) =>
      languageCode == 'en' ? 'en-US' : 'pt-PT';

  @override
  Future<Result<void>> speak(String text) async {
    try {
      final String code = await _languageCode?.call() ?? 'pt';
      await _tts.setLanguage(voiceLocale(code));
      await _tts.setSpeechRate(0.5);
      await _tts.speak(text);
      return const Success<void>(null);
    } catch (e) {
      return Fail<void>(PlatformFailure('Failed to speak', cause: e));
    }
  }

  @override
  Future<Result<void>> stop() async {
    try {
      await _tts.stop();
      return const Success<void>(null);
    } catch (e) {
      return Fail<void>(PlatformFailure('Failed to stop speech', cause: e));
    }
  }
}
