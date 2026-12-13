import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:guiago/core/app_info.dart';
import 'package:guiago/core/result/result.dart';
import 'package:guiago/core/services/app_database.dart';
import 'package:guiago/core/services/database_provider.dart';
import 'package:guiago/design_system/components/app_bottom_sheet.dart';
import 'package:guiago/features/onboarding/data/drift_settings_repository.dart';
import 'package:guiago/features/onboarding/domain/settings.dart';
import 'package:guiago/features/profile/presentation/screens/profile_screen.dart';
import 'package:guiago/features/scheduler/application/alarm_preferences_applier.dart';
import 'package:guiago/features/scheduler/data/alarm_preferences_providers.dart';
import 'package:guiago/features/scheduler/data/scheduler_providers.dart';
import 'package:guiago/features/scheduler/domain/alarm_notifier.dart';
import 'package:guiago/features/scheduler/domain/alarm_sound_previewer.dart';
import 'package:guiago/features/scheduler/domain/notification_sound.dart';
import 'package:guiago/l10n/app_localizations.dart';

class _FakeNotifier implements AlarmNotifier {
  int cancelAllCalls = 0;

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
  Future<Result<void>> cancelAll() async {
    cancelAllCalls++;
    return const Success<void>(null);
  }

  @override
  Stream<String> get onNotificationTapped => const Stream<String>.empty();

  @override
  Future<String?> checkLaunchPayload() async => null;
}

class _FakePreviewer implements AlarmSoundPreviewer {
  final List<NotificationSound> played = <NotificationSound>[];
  final List<bool> vibrations = <bool>[];

  @override
  Future<Result<void>> preview(
    NotificationSound sound, {
    required bool vibration,
  }) async {
    played.add(sound);
    vibrations.add(vibration);
    return const Success<void>(null);
  }
}

void main() {
  late AppDatabase db;
  late _FakeNotifier notifier;
  late _FakePreviewer previewer;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    notifier = _FakeNotifier();
    previewer = _FakePreviewer();
  });

  tearDown(() => db.close());

  Future<void> pumpProfile(
    WidgetTester tester, {
    Locale locale = const Locale('pt'),
    bool notifications = true,
  }) async {
    tester.view.physicalSize = const Size(800, 3000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await DriftSettingsRepository(db).saveSettings(
      Settings.initial.copyWith(
        userName: 'Ana',
        notificationsEnabled: notifications,
      ),
    );
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appDatabaseProvider.overrideWithValue(db),
          notificationServiceProvider.overrideWithValue(notifier),
          alarmSoundPreviewerProvider.overrideWithValue(previewer),
          alarmPreferencesApplierProvider.overrideWithValue(
            AlarmPreferencesApplier(notifier: notifier, rearm: () async {}),
          ),
        ],
        child: MaterialApp(
          locale: locale,
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: const <LocalizationsDelegate<dynamic>>[
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          home: const ProfileScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('the test row plays the chosen sound', (
    WidgetTester tester,
  ) async {
    await pumpProfile(tester);

    await tester.tap(find.text('Testar notificação'));
    await tester.pumpAndSettle();

    expect(previewer.played, <NotificationSound>[NotificationSound.system]);
    expect(previewer.vibrations, <bool>[true]);
    expect(find.text('Notificação de teste enviada.'), findsOneWidget);
  });

  testWidgets('the test row asks to enable notifications first', (
    WidgetTester tester,
  ) async {
    await pumpProfile(tester, notifications: false);

    await tester.tap(find.text('Testar notificação'));
    await tester.pumpAndSettle();

    expect(previewer.played, isEmpty);
    expect(find.text('Ative as notificações para testar.'), findsOneWidget);
  });

  testWidgets('the About row opens the sheet with the version', (
    WidgetTester tester,
  ) async {
    await pumpProfile(tester);

    expect(find.text(AppInfo.version), findsOneWidget);
    await tester.tap(find.text('Sobre o GuiaGo'));
    await tester.pumpAndSettle();

    expect(find.byType(AppBottomSheet), findsOneWidget);
    expect(find.text('Versão ${AppInfo.fullVersion}'), findsOneWidget);
  });

  testWidgets('the new rows follow the language', (
    WidgetTester tester,
  ) async {
    await pumpProfile(tester, locale: const Locale('en'));

    expect(find.text('Test notification'), findsOneWidget);
    await tester.tap(find.text('About GuiaGo'));
    await tester.pumpAndSettle();

    expect(find.text('Version ${AppInfo.fullVersion}'), findsOneWidget);
  });
}
