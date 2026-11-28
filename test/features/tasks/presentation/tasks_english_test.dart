import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:guiago/features/dashboard/domain/dashboard_period.dart';
import 'package:guiago/features/dashboard/presentation/widgets/dashboard_period_selector.dart';
import 'package:guiago/features/home/presentation/widgets/home_task_action_buttons.dart';
import 'package:guiago/features/insights/presentation/widgets/insights_top_tasks_card.dart';
import 'package:guiago/features/tasks/domain/recurrence_rule.dart';
import 'package:guiago/features/tasks/domain/task_priority.dart';
import 'package:guiago/features/tasks/presentation/widgets/task_create_minutes_selector.dart';
import 'package:guiago/features/tasks/presentation/widgets/task_create_priority_selector.dart';
import 'package:guiago/features/tasks/presentation/widgets/task_create_recurrence_selector.dart';
import 'package:guiago/features/tasks/presentation/widgets/tasks_empty_state.dart';
import 'package:guiago/features/tasks/presentation/widgets/tasks_segment_bar.dart';
import 'package:guiago/l10n/app_localizations.dart';

Widget _english(Widget child) => MaterialApp(
      locale: const Locale('en'),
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
  testWidgets('the segment bar says Today / Upcoming / Completed', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      _english(
        TasksSegmentBar(selected: TasksSegment.today, onSelected: (_) {}),
      ),
    );

    expect(find.text('Today'), findsOneWidget);
    expect(find.text('Upcoming'), findsOneWidget);
    expect(find.text('Completed'), findsOneWidget);
    expect(find.text('Hoje'), findsNothing);
  });

  testWidgets('the empty states are in English', (WidgetTester tester) async {
    await tester.pumpWidget(
      _english(
        TasksEmptyState(
          segment: TasksSegment.today,
          hasAnyTask: false,
          onCreate: () {},
        ),
      ),
    );

    expect(find.text('No tasks yet'), findsOneWidget);
    expect(find.text('New task'), findsOneWidget);

    await tester.pumpWidget(
      _english(
        TasksEmptyState(
          segment: TasksSegment.completed,
          hasAnyTask: true,
          onCreate: () {},
        ),
      ),
    );

    expect(find.text('Nothing completed yet'), findsOneWidget);
  });

  testWidgets('priority, minutes and recurrence chips are in English', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      _english(
        Column(
          children: <Widget>[
            TaskCreatePrioritySelector(
              selected: TaskPriority.low,
              onChanged: (_) {},
            ),
            TaskCreateMinutesSelector(
              options: const <int>[5, 10],
              selected: 5,
              onChanged: (_) {},
            ),
            TaskCreateRecurrenceSelector(
              selected: const RecurrenceRule.customDays(
                weekdays: <int>{1},
              ),
              onChanged: (_) {},
            ),
          ],
        ),
      ),
    );

    expect(find.text('Low'), findsOneWidget);
    expect(find.text('Medium'), findsOneWidget);
    expect(find.text('High'), findsOneWidget);
    expect(find.text('5 min'), findsOneWidget);
    expect(find.text('None'), findsOneWidget);
    expect(find.text('Daily'), findsOneWidget);
    expect(find.text('Weekly'), findsOneWidget);
    expect(find.text('Specific days'), findsOneWidget);
    // Weekday toggles: M T W T F S S.
    expect(find.text('M'), findsOneWidget);
    expect(find.text('W'), findsOneWidget);
    expect(find.text('T'), findsNWidgets(2));
    expect(find.text('S'), findsNWidgets(2));
  });

  testWidgets('the dashboard period selector is in English', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      _english(
        DashboardPeriodSelector(
          selected: DashboardPeriod.week,
          onChanged: (_) {},
        ),
      ),
    );

    expect(find.text('Today'), findsOneWidget);
    expect(find.text('Week'), findsOneWidget);
    expect(find.text('Month'), findsOneWidget);
  });

  testWidgets('the Home quick actions are in English', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      _english(
        HomeTaskActionButtons(
          canSnooze: true,
          onComplete: () {},
          onSnooze: () {},
        ),
      ),
    );

    expect(find.text('Snooze'), findsOneWidget);
    expect(find.text('Complete'), findsOneWidget);
  });

  testWidgets('the insights empty list is in English', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(_english(const InsightsTopTasksCard(tasks: [])));

    expect(find.text('MOST COMPLETED TASKS'), findsOneWidget);
    expect(find.text('No completed tasks yet'), findsOneWidget);
  });
}
