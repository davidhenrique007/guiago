import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:guiago/core/services/app_database.dart';
import 'package:guiago/core/services/database_provider.dart';
import 'package:guiago/features/onboarding/presentation/screens/onboarding_screen.dart';
import 'package:guiago/features/onboarding/presentation/screens/welcome_screen.dart';
import 'package:guiago/l10n/app_localizations.dart';

void main() {
  late AppDatabase db;

  setUp(() => db = AppDatabase.forTesting(NativeDatabase.memory()));

  tearDown(() => db.close());

  Future<void> pumpEnglish(WidgetTester tester, Widget home) async {
    final GoRouter router = GoRouter(
      initialLocation: '/start',
      routes: <RouteBase>[
        GoRoute(
          path: '/start',
          builder: (BuildContext context, GoRouterState state) => home,
        ),
        GoRoute(
          path: '/onboarding',
          builder: (BuildContext context, GoRouterState state) =>
              const Scaffold(body: Text('ONBOARDING')),
        ),
        GoRoute(
          path: '/home',
          builder: (BuildContext context, GoRouterState state) =>
              const Scaffold(body: Text('HOME')),
        ),
      ],
    );
    await tester.pumpWidget(
      ProviderScope(
        overrides: [appDatabaseProvider.overrideWithValue(db)],
        child: MaterialApp.router(
          routerConfig: router,
          locale: const Locale('en'),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: const <LocalizationsDelegate<dynamic>>[
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('the welcome screen is in English', (WidgetTester tester) async {
    await pumpEnglish(tester, const WelcomeScreen());

    expect(find.text('Welcome to GuiaGo'), findsOneWidget);
    expect(find.text('Get started'), findsOneWidget);
    expect(find.text('Começar'), findsNothing);
  });

  testWidgets('the five onboarding steps are in English', (
    WidgetTester tester,
  ) async {
    await pumpEnglish(tester, const OnboardingScreen());

    expect(find.text('What should we call you?'), findsOneWidget);
    expect(find.text('Back'), findsNothing);

    final List<String> titles = <String>[
      'What is your main goal?',
      'What is your daily window?',
      'How do you want to be notified?',
      'Default snooze and tolerance',
    ];
    for (final String title in titles) {
      await tester.tap(find.text('Continue'));
      await tester.pumpAndSettle();
      expect(find.text(title), findsOneWidget);
      expect(find.text('Back'), findsOneWidget);
    }

    expect(find.text('Default snooze'), findsOneWidget);
    expect(find.text('Finish'), findsOneWidget);
    expect(find.text('Continuar'), findsNothing);
  });
}
