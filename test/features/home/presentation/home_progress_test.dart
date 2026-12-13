import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:guiago/core/services/app_database.dart';
import 'package:guiago/core/services/database_provider.dart';
import 'package:guiago/design_system/design_system.dart';
import 'package:guiago/features/home/domain/home_snapshot.dart';
import 'package:guiago/features/home/domain/today_task_item.dart';
import 'package:guiago/features/home/presentation/screens/home_screen.dart';
import 'package:guiago/features/home/presentation/widgets/home_progress_card.dart';
import 'package:guiago/features/onboarding/data/drift_settings_repository.dart';
import 'package:guiago/features/onboarding/domain/settings.dart';
import 'package:guiago/features/tasks/domain/occurrence_status.dart';
import 'package:guiago/features/tasks/domain/task_priority.dart';
import 'package:guiago/l10n/app_localizations.dart';

TodayTaskItem _item(String id, OccurrenceStatus status) => TodayTaskItem(
      occurrenceId: 'o-$id',
      taskId: id,
      title: 'Tarefa $id',
      priority: TaskPriority.low,
      scheduledAt: DateTime(2026, 8, 24, 9),
      status: status,
    );

HomeSnapshot _snapshot(List<OccurrenceStatus> statuses) => HomeSnapshot(
      userName: 'Ana',
      today: DateTime(2026, 8, 24),
      todayTasks: <TodayTaskItem>[
        for (int i = 0; i < statuses.length; i++) _item('$i', statuses[i]),
      ],
    );

Widget _app(Widget child, {Locale locale = const Locale('pt')}) => MaterialApp(
      locale: locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const <LocalizationsDelegate<dynamic>>[
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      home: Scaffold(body: SingleChildScrollView(child: child)),
    );

void main() {
  group('HomeSnapshot counts (the productivity rule)', () {
    test('the percentage is completed / scheduled today', () {
      final HomeSnapshot s = _snapshot(<OccurrenceStatus>[
        OccurrenceStatus.completed,
        OccurrenceStatus.snoozed,
        OccurrenceStatus.missed,
        OccurrenceStatus.declined,
      ]);

      expect(s.progress, 0.25);
      expect(s.completedCount, 1);
      expect(s.snoozedCount, 1);
      expect(s.notFulfilledCount, 2);
      expect(AppProgressRing.percent(s.progress), 25);
    });

    test('nothing scheduled is 0 %, not a division by zero', () {
      final HomeSnapshot s = _snapshot(<OccurrenceStatus>[]);

      expect(s.progress, 0);
      expect(s.snoozedCount, 0);
      expect(s.notFulfilledCount, 0);
    });

    test('percent clamps and rounds', () {
      expect(AppProgressRing.percent(-1), 0);
      expect(AppProgressRing.percent(2), 100);
      expect(AppProgressRing.percent(1 / 3), 33);
    });
  });

  group('HomeProgressCard', () {
    testWidgets('shows the ring, the legend and the caption', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        _app(
          HomeProgressCard(
            snapshot: _snapshot(<OccurrenceStatus>[
              OccurrenceStatus.completed,
              OccurrenceStatus.snoozed,
              OccurrenceStatus.missed,
              OccurrenceStatus.scheduled,
            ]),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('25%'), findsOneWidget);
      expect(find.text('Concluídas'), findsOneWidget);
      expect(find.text('Com Snooze'), findsOneWidget);
      expect(find.text('Não cumpridas'), findsOneWidget);
      expect(find.text('1 de 4 concluídas'), findsOneWidget);
    });

    testWidgets('is in English when the app is', (WidgetTester tester) async {
      await tester.pumpWidget(
        _app(
          HomeProgressCard(
            snapshot: _snapshot(<OccurrenceStatus>[OccurrenceStatus.completed]),
          ),
          locale: const Locale('en'),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('100%'), findsOneWidget);
      expect(find.text('Completed'), findsOneWidget);
      expect(find.text('Snoozed'), findsOneWidget);
      expect(find.text('Not done'), findsOneWidget);
      expect(find.text('Concluídas'), findsNothing);
    });
  });

  group('AppProgressRingPainter', () {
    test('repaints only when something that is drawn changes', () {
      const AppProgressRingPainter a = AppProgressRingPainter(
        value: 0.5,
        track: Color(0xFF000000),
        start: Color(0xFF0000FF),
        end: Color(0xFF00FF00),
      );
      const AppProgressRingPainter same = AppProgressRingPainter(
        value: 0.5,
        track: Color(0xFF000000),
        start: Color(0xFF0000FF),
        end: Color(0xFF00FF00),
      );
      const AppProgressRingPainter other = AppProgressRingPainter(
        value: 0.6,
        track: Color(0xFF000000),
        start: Color(0xFF0000FF),
        end: Color(0xFF00FF00),
      );

      expect(a.shouldRepaint(same), isFalse);
      expect(a.shouldRepaint(other), isTrue);
    });
  });

  group('HomeScreen', () {
    late AppDatabase db;

    setUp(() => db = AppDatabase.forTesting(NativeDatabase.memory()));

    tearDown(() => db.close());

    testWidgets('shows streak, level and the 7-day trend under the list', (
      WidgetTester tester,
    ) async {
      await DriftSettingsRepository(
        db,
      ).saveSettings(Settings.initial.copyWith(userName: 'Ana'));

      await tester.pumpWidget(
        ProviderScope(
          overrides: [appDatabaseProvider.overrideWithValue(db)],
          child: _homeApp(),
        ),
      );
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(
        find.text('Tendência'),
        300,
        scrollable: find.byType(Scrollable).first,
      );

      expect(find.text('STREAK'), findsOneWidget);
      expect(find.text('NÍVEL ATUAL'), findsOneWidget);
      expect(find.text('Tendência'), findsOneWidget);
      // The avatar shows the initial when there is no photo.
      expect(find.text('A'), findsOneWidget);
    });
  });
}

Widget _homeApp() => const MaterialApp(home: HomeScreen());
