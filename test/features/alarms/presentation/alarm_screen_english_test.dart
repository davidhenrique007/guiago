import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:guiago/core/result/result.dart';
import 'package:guiago/core/services/app_database.dart';
import 'package:guiago/core/services/database_provider.dart';
import 'package:guiago/features/alarms/application/alarm_providers.dart';
import 'package:guiago/features/alarms/domain/tts_speaker.dart';
import 'package:guiago/features/alarms/presentation/screens/alarm_screen.dart';
import 'package:guiago/features/scheduler/data/scheduler_providers.dart';
import 'package:guiago/features/scheduler/domain/alarm_notifier.dart';
import 'package:guiago/features/tasks/data/drift_task_occurrence_repository.dart';
import 'package:guiago/features/tasks/data/drift_task_repository.dart';
import 'package:guiago/features/tasks/domain/occurrence_status.dart';
import 'package:guiago/features/tasks/domain/recurrence_rule.dart';
import 'package:guiago/features/tasks/domain/task.dart';
import 'package:guiago/features/tasks/domain/task_occurrence.dart';
import 'package:guiago/features/tasks/domain/task_priority.dart';
import 'package:guiago/l10n/app_localizations.dart';

class _Notifier implements AlarmNotifier {
  @override
  Future<Result<void>> scheduleAt({
    required int id,
    required String title,
    required String body,
    required DateTime scheduledAt,
    required String payload,
  }) async =>
      const Success<void>(null);

  @override
  Future<Result<void>> cancel(int id) async => const Success<void>(null);

  @override
  Future<Result<void>> cancelAll() async => const Success<void>(null);

  @override
  Stream<String> get onNotificationTapped => const Stream<String>.empty();

  @override
  Future<String?> checkLaunchPayload() async => null;
}

class _Tts implements TtsSpeaker {
  @override
  Future<Result<void>> speak(String text) async => const Success<void>(null);

  @override
  Future<Result<void>> stop() async => const Success<void>(null);
}

void main() {
  late AppDatabase db;

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    await DriftTaskRepository(db).saveTask(
      Task(
        id: 'task-1',
        title: 'Drink water',
        priority: TaskPriority.low,
        recurrenceRule: const RecurrenceRule.none(),
        defaultToleranceMinutes: 15,
        defaultSnoozeMinutes: 10,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
        isArchived: false,
      ),
    );
    await DriftTaskOccurrenceRepository(db).saveOccurrence(
      TaskOccurrence(
        id: 'occ-1',
        taskId: 'task-1',
        scheduledAt: DateTime(2026, 8, 14, 14),
        status: OccurrenceStatus.scheduled,
        snoozeCount: 0,
        toleranceMinutes: 15,
      ),
    );
  });

  tearDown(() => db.close());

  Future<void> pumpEnglish(WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appDatabaseProvider.overrideWithValue(db),
          notificationServiceProvider.overrideWithValue(_Notifier()),
          ttsServiceProvider.overrideWithValue(_Tts()),
        ],
        child: const MaterialApp(
          locale: Locale('en'),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: <LocalizationsDelegate<dynamic>>[
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          home: AlarmScreen(occurrenceId: 'occ-1'),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('the alarm screen is in English', (WidgetTester tester) async {
    await pumpEnglish(tester);

    expect(find.text('It is time for'), findsOneWidget);
    expect(find.text('Done'), findsOneWidget);
    expect(find.text('Snooze 10 min'), findsOneWidget);
    expect(find.text('I will not do it'), findsOneWidget);
    expect(find.text('Tolerance time: 15 min'), findsOneWidget);
    expect(find.text('14:00 · AUGUST 14'), findsOneWidget);
  });

  testWidgets('the decline sheet is in English', (WidgetTester tester) async {
    await pumpEnglish(tester);

    await tester.tap(find.text('I will not do it'));
    await tester.pumpAndSettle();

    expect(find.text('Why will you not do this now?'), findsOneWidget);
    for (final String reason in <String>[
      'No time',
      'Not available',
      'No longer needed',
      'Forgot',
      'Other',
    ]) {
      expect(find.text(reason), findsOneWidget);
    }
  });
}
