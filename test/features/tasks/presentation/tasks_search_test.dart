import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:guiago/core/services/app_database.dart';
import 'package:guiago/core/services/database_provider.dart';
import 'package:guiago/features/tasks/application/tasks_view_state.dart';
import 'package:guiago/features/tasks/data/drift_task_occurrence_repository.dart';
import 'package:guiago/features/tasks/data/drift_task_repository.dart';
import 'package:guiago/features/tasks/domain/occurrence_status.dart';
import 'package:guiago/features/tasks/domain/recurrence_rule.dart';
import 'package:guiago/features/tasks/domain/task.dart';
import 'package:guiago/features/tasks/domain/task_occurrence.dart';
import 'package:guiago/features/tasks/domain/task_priority.dart';
import 'package:guiago/features/tasks/presentation/screens/tasks_screen.dart';
import 'package:guiago/features/tasks/presentation/widgets/tasks_search_field.dart';

void main() {
  late AppDatabase db;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
  });

  tearDown(() => db.close());

  Future<void> seed(
    String id,
    String title,
    DateTime at,
    OccurrenceStatus status,
  ) async {
    final DateTime now = DateTime.now();
    await DriftTaskRepository(db).saveTask(
      Task(
        id: id,
        title: title,
        priority: TaskPriority.low,
        recurrenceRule: const RecurrenceRule.none(),
        defaultToleranceMinutes: 15,
        defaultSnoozeMinutes: 10,
        createdAt: now,
        updatedAt: now,
        isArchived: false,
      ),
    );
    await DriftTaskOccurrenceRepository(db).saveOccurrence(
      TaskOccurrence(
        id: 'o-$id',
        taskId: id,
        scheduledAt: at,
        status: status,
        snoozeCount: 0,
        toleranceMinutes: 15,
      ),
    );
  }

  Future<void> pumpScreen(WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [appDatabaseProvider.overrideWithValue(db)],
        child: const MaterialApp(home: TasksScreen()),
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> seedToday() async {
    final DateTime now = DateTime.now();
    final DateTime early = DateTime(now.year, now.month, now.day, 0, 1);
    await seed('t1', 'Beber água', early, OccurrenceStatus.scheduled);
    await seed('t2', 'Estudar Flutter', early, OccurrenceStatus.scheduled);
  }

  testWidgets('typing filters the list by title, ignoring case', (
    WidgetTester tester,
  ) async {
    await seedToday();
    await pumpScreen(tester);
    expect(find.text('Beber água'), findsOneWidget);
    expect(find.text('Estudar Flutter'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'FLUTTER');
    await tester.pumpAndSettle();

    expect(find.text('Estudar Flutter'), findsOneWidget);
    expect(find.text('Beber água'), findsNothing);
  });

  testWidgets('a search without matches says so, and clearing restores', (
    WidgetTester tester,
  ) async {
    await seedToday();
    await pumpScreen(tester);

    await tester.enterText(find.byType(TextField), 'zzz');
    await tester.pumpAndSettle();
    expect(find.text('Nenhuma tarefa encontrada'), findsOneWidget);
    expect(find.text('Ainda sem tarefas'), findsNothing);

    await tester.tap(find.byTooltip('Limpar pesquisa'));
    await tester.pumpAndSettle();

    expect(find.text('Nenhuma tarefa encontrada'), findsNothing);
    expect(find.text('Beber água'), findsOneWidget);
    expect(find.text('Estudar Flutter'), findsOneWidget);
  });

  testWidgets('the search follows the segment that is open', (
    WidgetTester tester,
  ) async {
    await seedToday();
    await pumpScreen(tester);

    await tester.enterText(find.byType(TextField), 'Beber');
    await tester.tap(find.text('Próximas'));
    await tester.pumpAndSettle();

    // Nothing upcoming at all: the normal empty state, not "no results".
    expect(find.text('Nenhuma tarefa encontrada'), findsNothing);
    expect(find.text('Beber água'), findsNothing);
  });

  test('filter keeps everything for an empty or blank query', () {
    final List<TaskListItem> items = <TaskListItem>[
      TaskListItem(
        occurrenceId: 'o',
        taskId: 't',
        title: 'Ler',
        priority: TaskPriority.low,
        scheduledAt: DateTime(2026, 1, 1),
        status: OccurrenceStatus.scheduled,
      ),
    ];
    expect(TasksSearchField.filter(items, ''), items);
    expect(TasksSearchField.filter(items, '   '), items);
    expect(TasksSearchField.filter(items, ' ler '), items);
    expect(TasksSearchField.filter(items, 'x'), isEmpty);
  });
}
