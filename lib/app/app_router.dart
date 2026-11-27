import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../core/routing/app_routes.dart';
import '../core/utils/app_motion.dart';
import '../features/goals/presentation/pages/goals_page.dart';
import '../features/home/presentation/pages/home_page.dart';
import '../features/insights/presentation/pages/insights_page.dart';
import '../features/journal/presentation/pages/add_journal_entry_page.dart';
import '../features/journal/presentation/pages/journal_entry_page.dart';
import '../features/journal/presentation/pages/journal_page.dart';
import 'app_shell.dart';

/// Declarative routes: a stateful shell with one branch per tab so each tab
/// keeps its own navigator and scroll position.
GoRouter createAppRouter() {
  return GoRouter(
    initialLocation: AppRoutes.home,
    routes: [
      StatefulShellRoute(
        builder: (context, state, navigationShell) => navigationShell,
        navigatorContainerBuilder: (context, navigationShell, children) =>
            AppShell(navigationShell: navigationShell, children: children),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.home,
                pageBuilder: (context, state) =>
                    const NoTransitionPage(child: HomePage()),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.goals,
                pageBuilder: (context, state) =>
                    const NoTransitionPage(child: GoalsPage()),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.journal,
                pageBuilder: (context, state) =>
                    const NoTransitionPage(child: JournalPage()),
                routes: [
                  GoRoute(
                    path: AppRoutes.journalNewEntry,
                    name: AppRoutes.journalNewEntryName,
                    pageBuilder: (context, state) => _slideUpPage(
                      state: state,
                      child: const AddJournalEntryPage(),
                    ),
                  ),
                  GoRoute(
                    path: AppRoutes.journalEntry,
                    name: AppRoutes.journalEntryName,
                    pageBuilder: (context, state) => _slideInPage(
                      state: state,
                      child: JournalEntryPage(
                        entryId: state.pathParameters['id']!,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.insights,
                pageBuilder: (context, state) =>
                    const NoTransitionPage(child: InsightsPage()),
              ),
            ],
          ),
        ],
      ),
    ],
  );
}

CustomTransitionPage<void> _slideUpPage({
  required GoRouterState state,
  required Widget child,
}) {
  return CustomTransitionPage<void>(
    key: state.pageKey,
    child: child,
    transitionDuration: AppMotion.medium,
    reverseTransitionDuration: AppMotion.medium,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final curved = CurvedAnimation(
        parent: animation,
        curve: AppMotion.emphasized,
        reverseCurve: Curves.easeInCubic,
      );
      return FadeTransition(
        opacity: curved,
        child: SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0, 0.08),
            end: Offset.zero,
          ).animate(curved),
          child: child,
        ),
      );
    },
  );
}

CustomTransitionPage<void> _slideInPage({
  required GoRouterState state,
  required Widget child,
}) {
  return CustomTransitionPage<void>(
    key: state.pageKey,
    child: child,
    transitionDuration: AppMotion.medium,
    reverseTransitionDuration: AppMotion.medium,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final curved = CurvedAnimation(
        parent: animation,
        curve: AppMotion.emphasized,
        reverseCurve: Curves.easeInCubic,
      );
      return FadeTransition(
        opacity: curved,
        child: SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0.06, 0),
            end: Offset.zero,
          ).animate(curved),
          child: child,
        ),
      );
    },
  );
}
