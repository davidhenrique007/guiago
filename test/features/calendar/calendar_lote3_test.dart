import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:guiago/core/services/app_database.dart';
import 'package:guiago/design_system/design_system.dart';
import 'package:guiago/features/calendar/application/calendar_service.dart';
import 'package:guiago/features/calendar/domain/calendar_month_snapshot.dart';
import 'package:guiago/features/calendar/presentation/widgets/calendar_legend.dart';
import 'package:guiago/features/calendar/presentation/widgets/calendar_month_grid.dart';
import 'package:guiago/features/calendar/presentation/widgets/calendar_year_grid.dart';
import 'package:guiago/features/tasks/data/drift_task_occurrence_repository.dart';
import 'package:guiago/features/tasks/data/drift_task_repository.dart';
import 'package:guiago/features/tasks/domain/occurrence_status.dart';
import 'package:guiago/features/tasks/domain/recurrence_rule.dart';
import 'package:guiago/features/tasks/domain/task.dart';
import 'package:guiago/features/tasks/domain/task_occurrence.dart';
import 'package:guiago/features/tasks/domain/task_priority.dart';

void main() {
  late AppDatabase db;
  late CalendarService service;
  late DriftTaskRepository tasks;
  late DriftTaskOccurrenceRepository occurrences;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    tasks = DriftTaskRepository(db);
    occurrences = DriftTaskOccurrenceRepository(db);
    service = CalendarService(
      occurrenceRepository: occurrences,
      taskRepository: tasks,
    );
  });

  tearDown(() => db.close());

  Future<void> seedTask({String? description}) {
    final DateTime now = DateTime.now();
    return tasks.saveTask(
      Task(
        id: 't1',
        title: 'Estudar',
        description: description,
        priority: TaskPriority.high,
        recurrenceRule: const RecurrenceRule.daily(),
        defaultToleranceMinutes: 15,
        defaultSnoozeMinutes: 10,
        createdAt: now,
        updatedAt: now,
        isArchived: false,
      ),
    );
  }

  Future<void> seedOccurrence(
    String id,
    DateTime at, {
    OccurrenceStatus status = OccurrenceStatus.scheduled,
    int snoozeCount = 0,
  }) {
    return occurrences.saveOccurrence(
      TaskOccurrence(
        id: id,
        taskId: 't1',
        scheduledAt: at,
        status: status,
        snoozeCount: snoozeCount,
        toleranceMinutes: 25,
      ),
    );
  }

  group('loadMonth completed counts', () {
    test('counts what is completed, per day', () async {
      await seedTask();
      await seedOccurrence(
        'o1',
        DateTime(2030, 6, 15, 8),
        status: OccurrenceStatus.completed,
      );
      await seedOccurrence('o2', DateTime(2030, 6, 15, 20));
      await seedOccurrence(
        'o3',
        DateTime(2030, 6, 20, 9),
        status: OccurrenceStatus.completed,
      );
      await seedOccurrence(
        'o4',
        DateTime(2030, 6, 21, 9),
        status: OccurrenceStatus.missed,
      );

      final CalendarMonthSnapshot s =
          (await service.loadMonth(DateTime(2030, 6, 1))).valueOrNull!;

      expect(s.countFor(15), 2);
      expect(s.completedFor(15), 1);
      expect(s.completedFor(20), 1);
      expect(s.countFor(21), 1);
      expect(s.completedFor(21), 0);
      expect(s.completedFor(1), 0);
    });

    test('cancelled occurrences are neither counted nor completed', () async {
      await seedTask();
      await seedOccurrence(
        'o1',
        DateTime(2030, 6, 15, 8),
        status: OccurrenceStatus.cancelled,
      );

      final CalendarMonthSnapshot s =
          (await service.loadMonth(DateTime(2030, 6, 1))).valueOrNull!;

      expect(s.countFor(15), 0);
      expect(s.completedFor(15), 0);
    });
  });

  group('month grid dots', () {
    final DateTime june = DateTime(2030, 6, 15);

    Finder dots(Color color) => find.byWidgetPredicate(
          (Widget w) =>
              w is Container &&
              w.constraints?.maxWidth == 5 &&
              w.decoration is BoxDecoration &&
              (w.decoration! as BoxDecoration).color == color,
        );

    Future<void> pumpGrid(
      WidgetTester tester, {
      required Map<int, int> counts,
      required Map<int, int> completed,
    }) {
      return tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CalendarMonthGrid(
              selectedDay: june,
              taskCountByDay: counts,
              completedCountByDay: completed,
              onSelected: (_) {},
              onPreviousMonth: () {},
              onNextMonth: () {},
            ),
          ),
        ),
      );
    }

    testWidgets('one dot per task up to three; green only when all done', (
      WidgetTester tester,
    ) async {
      await pumpGrid(
        tester,
        // 10: one task, done. 12: three pending. 20: five, two done.
        counts: const <int, int>{10: 1, 12: 3, 20: 5},
        completed: const <int, int>{10: 1, 20: 2},
      );

      expect(dots(AppColors.success), findsNWidgets(1));
      // 12 shows 3 and 20 shows 3 (capped): both still have pending work.
      expect(dots(AppColors.accent), findsNWidgets(6));
    });

    testWidgets('without completed data every task day is pending', (
      WidgetTester tester,
    ) async {
      await pumpGrid(
        tester,
        counts: const <int, int>{10: 1},
        completed: const <int, int>{},
      );

      expect(dots(AppColors.accent), findsNWidgets(1));
      expect(dots(AppColors.success), findsNothing);
    });
  });

  group('year heat', () {
    test('intensity is relative to the busiest month', () {
      expect(intensityOf(0, 10), 0);
      expect(intensityOf(5, 10), 0.5);
      expect(intensityOf(10, 10), 1);
      expect(intensityOf(3, 0), 0);
      expect(intensityOf(20, 10), 1);
    });

    testWidgets('the busiest month tile is tinted more than a quiet one', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(
              child: CalendarYearGrid(
                year: 2030,
                taskCountByMonth: const <int, int>{1: 10, 2: 1},
                onMonthSelected: (_) {},
                onPreviousYear: () {},
                onNextYear: () {},
              ),
            ),
          ),
        ),
      );

      Color tileColor(String month) {
        final Container tile = tester.widget<Container>(
          find
              .ancestor(
                of: find.text(month),
                matching: find.byType(Container),
              )
              .first,
        );
        return (tile.decoration! as BoxDecoration).color!;
      }

      expect(tileColor('Janeiro'), isNot(tileColor('Fevereiro')));
      expect(tileColor('Fevereiro'), isNot(tileColor('Março')));
    });
  });

  testWidgets('the legend explains the dots', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: CalendarLegend())),
    );

    expect(find.text('Pendente'), findsOneWidget);
    expect(find.text('Concluída'), findsOneWidget);
  });
}
