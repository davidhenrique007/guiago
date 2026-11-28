import 'package:drift/native.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:guiago/core/result/result.dart';
import 'package:guiago/core/services/app_database.dart';
import 'package:guiago/features/alarms/domain/decline_reason.dart';
import 'package:guiago/features/alarms/infrastructure/tts_service.dart';
import 'package:guiago/features/alarms/presentation/decline_reason_labels.dart';
import 'package:guiago/features/scheduler/application/scheduler_engine.dart';
import 'package:guiago/features/scheduler/data/drift_alarm_repository.dart';
import 'package:guiago/features/scheduler/domain/alarm_notifier.dart';
import 'package:guiago/features/scheduler/domain/alarm_preferences.dart';
import 'package:guiago/features/tasks/data/drift_task_occurrence_repository.dart';
import 'package:guiago/features/tasks/data/drift_task_repository.dart';
import 'package:guiago/features/tasks/domain/occurrence_status.dart';
import 'package:guiago/features/tasks/domain/recurrence_rule.dart';
import 'package:guiago/features/tasks/domain/task.dart';
import 'package:guiago/features/tasks/domain/task_occurrence.dart';
import 'package:guiago/features/tasks/domain/task_priority.dart';
import 'package:guiago/l10n/app_localizations.dart';
import 'package:guiago/l10n/app_localizations_en.dart';
import 'package:guiago/l10n/app_localizations_pt.dart';

class _CapturingNotifier implements AlarmNotifier {
  final List<String> bodies = <String>[];

  @override
  Future<Result<void>> scheduleAt({
    required int id,
    required String title,
    required String body,
    required DateTime scheduledAt,
    required String payload,
  }) async {
    bodies.add(body);
    return const Success<void>(null);
  }

  @override
  Future<Result<void>> cancel(int id) async => const Success<void>(null);

  @override
  Future<Result<void>> cancelAll() async => const Success<void>(null);

  @override
  Stream<String> get onNotificationTapped => const Stream<String>.empty();

  @override
  Future<String?> checkLaunchPayload() async => null;
}

class _Source implements AlarmPreferencesSource {
  const _Source(this.languageCode);

  final String languageCode;

  @override
  Future<AlarmPreferences> current() async => AlarmPreferences(
        notificationsEnabled: true,
        sound: AlarmPreferences.fallback.sound,
        vibrationEnabled: true,
        languageCode: languageCode,
      );
}

void main() {
  const AppLocalizations pt = AppLocalizationsPt();
  const AppLocalizations en = AppLocalizationsEn();

  group('K2b texts', () {
    test('the same member exists in both languages and they differ', () {
      final List<(String, String)> pairs = <(String, String)>[
        (pt.notificationBody, en.notificationBody),
        (pt.welcomeTitle, en.welcomeTitle),
        (pt.onboardingContinue, en.onboardingContinue),
        (pt.stepProfileTitle, en.stepProfileTitle),
        (pt.stepDefaultsTitle, en.stepDefaultsTitle),
        (pt.alarmItsTimeFor, en.alarmItsTimeFor),
        (pt.alarmSnooze(10), en.alarmSnooze(10)),
        (pt.alarmTolerance(15), en.alarmTolerance(15)),
        (pt.declineSheetTitle, en.declineSheetTitle),
        (pt.placeholderTitle, en.placeholderTitle),
      ];
      for (final (String a, String b) in pairs) {
        expect(a, isNotEmpty);
        expect(b, isNotEmpty);
        expect(a, isNot(b));
      }
    });

    test('minutes are interpolated', () {
      expect(pt.alarmSnooze(10), 'Adiar 10 min');
      expect(en.alarmSnooze(10), 'Snooze 10 min');
      expect(pt.alarmTolerance(15), 'Tempo de tolerância: 15 min');
      expect(en.alarmTolerance(15), 'Tolerance time: 15 min');
    });

    test('dayAndMonthUpper follows the language', () {
      final DateTime d = DateTime(2026, 8, 14);
      expect(pt.dayAndMonthUpper(d), '14 DE AGOSTO');
      expect(en.dayAndMonthUpper(d), 'AUGUST 14');
    });

    test('every decline reason has a label in both languages', () {
      for (final DeclineReason r in DeclineReason.values) {
        expect(DeclineReasonLabels.localized(pt, r), r.label);
        expect(DeclineReasonLabels.localized(en, r), isNotEmpty);
      }
      expect(
        DeclineReasonLabels.localized(en, DeclineReason.noTime),
        'No time',
      );
    });
  });

  group('TTS voice', () {
    test('follows the app language', () {
      expect(TtsService.voiceLocale('pt'), 'pt-PT');
      expect(TtsService.voiceLocale('en'), 'en-US');
      expect(TtsService.voiceLocale('xx'), 'pt-PT');
    });
  });

  group('notification text', () {
    late AppDatabase db;

    setUp(() => db = AppDatabase.forTesting(NativeDatabase.memory()));

    tearDown(() => db.close());

    Future<String> bodyFor(String? languageCode) async {
      final DriftTaskRepository tasks = DriftTaskRepository(db);
      final DriftTaskOccurrenceRepository occurrences =
          DriftTaskOccurrenceRepository(db);
      await tasks.saveTask(
        Task(
          id: 'task-1',
          title: 'Beber água',
          priority: TaskPriority.low,
          recurrenceRule: const RecurrenceRule.none(),
          defaultToleranceMinutes: 15,
          defaultSnoozeMinutes: 10,
          createdAt: DateTime(2026, 8, 24, 9),
          updatedAt: DateTime(2026, 8, 24, 9),
          isArchived: false,
        ),
      );
      final TaskOccurrence occurrence = TaskOccurrence(
        id: 'occ-1',
        taskId: 'task-1',
        scheduledAt: DateTime(2026, 8, 24, 9),
        status: OccurrenceStatus.scheduled,
        snoozeCount: 0,
        toleranceMinutes: 15,
      );
      await occurrences.saveOccurrence(occurrence);
      final _CapturingNotifier notifier = _CapturingNotifier();
      final SchedulerEngine engine = SchedulerEngine(
        notificationService: notifier,
        alarmRepository: DriftAlarmRepository(db),
        occurrenceRepository: occurrences,
        taskRepository: tasks,
        preferences: languageCode == null ? null : _Source(languageCode),
      );
      final Result<void> result = await engine.scheduleOccurrence(occurrence);
      expect(result.isSuccess, isTrue);
      return notifier.bodies.single;
    }

    test('is Portuguese by default', () async {
      expect(await bodyFor(null), pt.notificationBody);
    });

    test('is English when the app language is English', () async {
      expect(await bodyFor('en'), en.notificationBody);
    });
  });

  test('AppLocalizations.forLocale picks the language', () {
    expect(
      AppLocalizations.forLocale(const Locale('en')).welcomeStart,
      'Get started',
    );
    expect(
      AppLocalizations.forLocale(const Locale('pt')).welcomeStart,
      'Começar',
    );
  });
}
