import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/alarms/presentation/screens/alarm_screen.dart';
import '../../features/calendar/presentation/screens/calendar_screen.dart';
import '../../features/dashboard/presentation/screens/dashboard_screen.dart';
import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/insights/presentation/screens/insights_screen.dart';
import '../../features/onboarding/presentation/screens/onboarding_screen.dart';
import '../../features/onboarding/presentation/screens/splash_screen.dart';
import '../../features/onboarding/presentation/screens/welcome_screen.dart';
import '../../features/profile/presentation/screens/profile_screen.dart';
import '../../features/tasks/presentation/screens/task_create_screen.dart';
import '../../features/tasks/presentation/screens/tasks_screen.dart';
import 'app_page.dart';
import 'app_shell.dart';

part 'app_routes.dart';

/// Root router provider.
final Provider<GoRouter> appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: AppRoutes.splash,
    routes: <RouteBase>[
      GoRoute(
        path: AppRoutes.splash,
        name: AppRoutes.splashName,
        builder: (BuildContext context, GoRouterState state) =>
            const SplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.welcome,
        name: AppRoutes.welcomeName,
        pageBuilder: (BuildContext context, GoRouterState state) =>
            appPage(state, const WelcomeScreen()),
      ),
      GoRoute(
        path: AppRoutes.onboarding,
        name: AppRoutes.onboardingName,
        pageBuilder: (BuildContext context, GoRouterState state) =>
            appPage(state, const OnboardingScreen()),
      ),
      StatefulShellRoute.indexedStack(
        builder: (
          BuildContext context,
          GoRouterState state,
          StatefulNavigationShell navigationShell,
        ) =>
            AppShell(navigationShell: navigationShell),
        branches: <StatefulShellBranch>[
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: AppRoutes.home,
                name: AppRoutes.homeName,
                builder: (BuildContext context, GoRouterState state) =>
                    const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: AppRoutes.tasks,
                name: AppRoutes.tasksName,
                builder: (BuildContext context, GoRouterState state) =>
                    const TasksScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: AppRoutes.calendar,
                name: AppRoutes.calendarName,
                builder: (BuildContext context, GoRouterState state) =>
                    const CalendarScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: AppRoutes.progress,
                name: AppRoutes.progressName,
                builder: (BuildContext context, GoRouterState state) =>
                    const DashboardScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: AppRoutes.profile,
                name: AppRoutes.profileName,
                builder: (BuildContext context, GoRouterState state) =>
                    const ProfileScreen(),
                routes: <RouteBase>[
                  GoRoute(
                    path: 'insights',
                    name: AppRoutes.profileInsightsName,
                    builder: (BuildContext context, GoRouterState state) =>
                        const InsightsScreen(),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: AppRoutes.taskCreate,
        name: AppRoutes.taskCreateName,
        pageBuilder: (BuildContext context, GoRouterState state) {
          // The Calendar passes the selected day as `extra`.
          final Object? extra = state.extra;
          return appPage(
            state,
            TaskCreateScreen(initialDate: extra is DateTime ? extra : null),
          );
        },
      ),
      GoRoute(
        path: AppRoutes.taskEdit,
        name: AppRoutes.taskEditName,
        pageBuilder: (BuildContext context, GoRouterState state) => appPage(
          state,
          TaskCreateScreen(taskId: state.pathParameters['taskId']),
        ),
      ),
      GoRoute(
        path: AppRoutes.alarm,
        name: AppRoutes.alarmName,
        pageBuilder: (BuildContext context, GoRouterState state) => appPage(
          state,
          AlarmScreen(occurrenceId: state.pathParameters['occurrenceId']!),
        ),
      ),
    ],
  );
});
