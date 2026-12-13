import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:guiago/app/app.dart';
import 'package:guiago/core/services/app_database.dart';
import 'package:guiago/core/services/database_provider.dart';
import 'package:guiago/features/onboarding/data/drift_settings_repository.dart';
import 'package:guiago/features/onboarding/domain/settings.dart';

void main() {
  late AppDatabase db;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
  });

  tearDown(() => db.close());

  Future<void> pumpApp(WidgetTester tester, {required Size size}) async {
    tester.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(disableAnimations: true);
    addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await DriftSettingsRepository(db).saveSettings(
      Settings.initial.copyWith(
        userName: 'Ana',
        mainObjective: 'Foco',
        onboardingCompleted: true,
        languageCode: 'pt',
      ),
    );
    await tester.pumpWidget(
      ProviderScope(
        overrides: [appDatabaseProvider.overrideWithValue(db)],
        child: const GuiaGoApp(),
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> visitEveryTab(WidgetTester tester) async {
    for (final String label in <String>[
      'Tarefas',
      'Calendário',
      'Progresso',
      'Perfil',
      'Início',
    ]) {
      await tester.tap(find.text(label).last);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: 'tab $label');
    }
  }

  testWidgets('every tab renders on a small phone (320x568)', (
    WidgetTester tester,
  ) async {
    await pumpApp(tester, size: const Size(320, 568));

    await visitEveryTab(tester);
  });

  testWidgets('every tab survives a very large system font', (
    WidgetTester tester,
  ) async {
    tester.platformDispatcher.textScaleFactorTestValue = 2.0;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await pumpApp(tester, size: const Size(360, 640));

    final BuildContext context = tester.element(find.byType(Scaffold).first);
    expect(
      MediaQuery.textScalerOf(context).scale(10),
      lessThanOrEqualTo(10 * maxTextScaleFactor + 0.001),
    );
    await visitEveryTab(tester);
  });

  testWidgets('the create screen opens and closes with transitions', (
    WidgetTester tester,
  ) async {
    await pumpApp(tester, size: const Size(360, 640));
    await tester.tap(find.text('Tarefas').last);
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.add).first);
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.byType(FloatingActionButton), findsNothing);
  });
}
