import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:guiago/core/services/app_database.dart';
import 'package:guiago/core/services/database_provider.dart';
import 'package:guiago/features/achievements/application/achievement_evaluator.dart';
import 'package:guiago/features/achievements/application/achievements_service.dart';
import 'package:guiago/features/achievements/domain/achievement.dart';
import 'package:guiago/features/achievements/presentation/achievement_labels.dart';
import 'package:guiago/features/achievements/presentation/widgets/achievements_card.dart';
import 'package:guiago/features/dashboard/presentation/screens/dashboard_screen.dart';
import 'package:guiago/features/performance/data/performance_providers.dart';
import 'package:guiago/features/performance/domain/level.dart';
import 'package:guiago/features/profile/presentation/widgets/profile_progress_card.dart';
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

Achievement _find(List<Achievement> all, AchievementId id) =>
    all.firstWhere((Achievement a) => a.id == id);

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
  group('AchievementEvaluator', () {
    test('a new user has nothing unlocked', () {
      final List<Achievement> all = AchievementEvaluator.evaluate(
        AchievementInputs.empty,
      );

      expect(all.length, AchievementId.values.length);
      expect(AchievementEvaluator.unlockedCount(all), 0);
    });

    test('completed tasks unlock the task achievements by threshold', () {
      final List<Achievement> all = AchievementEvaluator.evaluate(
        const AchievementInputs(
          completedTotal: 10,
          longestStreak: 0,
          tier: LevelTier.beginner,
        ),
      );

      expect(_find(all, AchievementId.firstTask).unlocked, isTrue);
      expect(_find(all, AchievementId.tasks10).unlocked, isTrue);
      expect(_find(all, AchievementId.tasks50).unlocked, isFalse);
      expect(_find(all, AchievementId.tasks50).progress, 0.2);
    });

    test('the best streak unlocks the streak achievements', () {
      final List<Achievement> all = AchievementEvaluator.evaluate(
        const AchievementInputs(
          completedTotal: 0,
          longestStreak: 7,
          tier: LevelTier.beginner,
        ),
      );

      expect(_find(all, AchievementId.streak3).unlocked, isTrue);
      expect(_find(all, AchievementId.streak7).unlocked, isTrue);
      expect(_find(all, AchievementId.streak30).unlocked, isFalse);
    });

    test('the level unlocks Disciplined at its tier and Elite above', () {
      List<Achievement> at(LevelTier tier) => AchievementEvaluator.evaluate(
            AchievementInputs(completedTotal: 0, longestStreak: 0, tier: tier),
          );

      expect(
        _find(at(LevelTier.consistent), AchievementId.levelDisciplined)
            .unlocked,
        isFalse,
      );
      expect(
        _find(at(LevelTier.disciplined), AchievementId.levelDisciplined)
            .unlocked,
        isTrue,
      );
      expect(
        _find(at(LevelTier.disciplined), AchievementId.levelElite).unlocked,
        isFalse,
      );
      expect(
        _find(at(LevelTier.elite), AchievementId.levelElite).unlocked,
        isTrue,
      );
    });

    test('progress never goes past 1', () {
      const Achievement a = Achievement(
        id: AchievementId.firstTask,
        current: 99,
      );

      expect(a.progress, 1);
      expect(a.unlocked, isTrue);
    });
  });

  group('labels', () {
    test('every achievement has a title and a description in both languages',
        () {
      for (final AchievementId id in AchievementId.values) {
        for (final AppLocalizations l10n in <AppLocalizations>[
          const AppLocalizationsPt(),
          const AppLocalizationsEn(),
        ]) {
          expect(AchievementLabels.title(l10n, id), isNotEmpty);
          expect(AchievementLabels.description(l10n, id), isNotEmpty);
        }
        // Titles may coincide ("Elite" is the same word); descriptions
        // never do.
        expect(
          AchievementLabels.description(const AppLocalizationsPt(), id),
          isNot(AchievementLabels.description(const AppLocalizationsEn(), id)),
          reason: '$id',
        );
      }
    });
  });

  group('with a database', () {
    late AppDatabase db;

    setUp(() => db = AppDatabase.forTesting(NativeDatabase.memory()));

    tearDown(() => db.close());

    Future<void> seedCompleted(int count) async {
      final DateTime now = DateTime.now();
      await DriftTaskRepository(db).saveTask(
        Task(
          id: 't1',
          title: 'Estudar',
          priority: TaskPriority.low,
          recurrenceRule: const RecurrenceRule.none(),
          defaultToleranceMinutes: 15,
          defaultSnoozeMinutes: 10,
          createdAt: now,
          updatedAt: now,
          isArchived: false,
        ),
      );
      final DriftTaskOccurrenceRepository repo =
          DriftTaskOccurrenceRepository(db);
      for (int i = 0; i < count; i++) {
        await repo.saveOccurrence(
          TaskOccurrence(
            id: 'o$i',
            taskId: 't1',
            scheduledAt: DateTime(2030, 1, 1 + i, 9),
            status: i == count - 1
                ? OccurrenceStatus.missed
                : OccurrenceStatus.completed,
            snoozeCount: 0,
            toleranceMinutes: 15,
          ),
        );
      }
    }

    test('the service counts only completed occurrences', () async {
      await seedCompleted(4); // 3 completed + 1 missed
      final ProviderContainer container = ProviderContainer(
        overrides: [appDatabaseProvider.overrideWithValue(db)],
      );
      addTearDown(container.dispose);
      final AchievementsService service = AchievementsService(
        occurrenceRepository: DriftTaskOccurrenceRepository(db),
        levelRepository: container.read(levelRepositoryProvider),
        streakRepository: container.read(streakRepositoryProvider),
      );

      final List<Achievement> all = (await service.load()).valueOrNull!;

      expect(_find(all, AchievementId.firstTask).current, 3);
      expect(_find(all, AchievementId.firstTask).unlocked, isTrue);
      expect(_find(all, AchievementId.tasks10).unlocked, isFalse);
      expect(_find(all, AchievementId.streak3).current, 0);
    });

    testWidgets('the Progress tab lists the achievements', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [appDatabaseProvider.overrideWithValue(db)],
          child: const MaterialApp(home: DashboardScreen()),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('CONQUISTAS'), findsOneWidget);
      expect(find.text('0 de 9 desbloqueadas'), findsOneWidget);
    });

    testWidgets('the Profile summary shows level, score and achievements', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [appDatabaseProvider.overrideWithValue(db)],
          child: const MaterialApp(
            home: Scaffold(body: ProfileProgressCard()),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Iniciante'), findsOneWidget);
      expect(find.text('0 pontos'), findsOneWidget);
      expect(find.text('0/9'), findsOneWidget);
      expect(find.text('Nível'), findsOneWidget);
      expect(find.text('Pontuação'), findsOneWidget);
      expect(find.text('Conquistas'), findsOneWidget);
    });
  });

  group('AchievementsView', () {
    final List<Achievement> sample = AchievementEvaluator.evaluate(
      const AchievementInputs(
        completedTotal: 1,
        longestStreak: 0,
        tier: LevelTier.beginner,
      ),
    );

    testWidgets('says how many are unlocked, in Portuguese', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(_app(AchievementsView(achievements: sample)));

      expect(find.text('1 de 9 desbloqueadas'), findsOneWidget);
      expect(find.text('Primeiro passo'), findsOneWidget);
      expect(find.byIcon(Icons.check_circle), findsOneWidget);
    });

    testWidgets('and in English', (WidgetTester tester) async {
      await tester.pumpWidget(
        _app(
          AchievementsView(achievements: sample),
          locale: const Locale('en'),
        ),
      );

      expect(find.text('1 of 9 unlocked'), findsOneWidget);
      expect(find.text('First step'), findsOneWidget);
      expect(find.text('ACHIEVEMENTS'), findsOneWidget);
    });
  });
}
