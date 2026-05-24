import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:nebosh_idip/features/splash/splash_screen.dart';
import 'package:nebosh_idip/features/onboarding/onboarding_screen.dart';
import 'package:nebosh_idip/features/home/home_screen.dart';
import 'package:nebosh_idip/features/learning/module_list_screen.dart';
import 'package:nebosh_idip/features/learning/module_detail_screen.dart';
import 'package:nebosh_idip/features/learning/lesson_screen.dart';
import 'package:nebosh_idip/features/practice/practice_screen.dart';
import 'package:nebosh_idip/features/practice/quiz_screen.dart';
import 'package:nebosh_idip/features/interview/interview_screen.dart';
import 'package:nebosh_idip/features/projects/projects_screen.dart';
import 'package:nebosh_idip/features/resources/resources_screen.dart';
import 'package:nebosh_idip/features/search/search_screen.dart';
import 'package:nebosh_idip/features/bookmarks/bookmarks_screen.dart';
import 'package:nebosh_idip/features/settings/settings_screen.dart';
import 'package:nebosh_idip/features/settings/about_screen.dart';

// Navigator keys for each bottom-nav branch.
final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _homeNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'home');
final _learnNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'learn');
final _practiceNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'practice');
final _moreNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'more');

/// Centralised GoRouter configuration for the NEBOSH iDiP app.
class AppRouter {
  AppRouter._();

  static final GoRouter router = GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/splash',
    routes: [
      // ── Splash (shown once on launch) ──────────────
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashScreen(),
      ),

      // ── Onboarding (first time only) ──────────────
      GoRoute(
        path: '/onboarding',
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: const OnboardingScreen(),
          transitionsBuilder: (context, animation, _, child) =>
              FadeTransition(opacity: animation, child: child),
        ),
      ),

      // ── Main shell with bottom navigation ──────────
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            ScaffoldWithNavBar(navigationShell: navigationShell),
        branches: [
          // Branch 1 – Home
          StatefulShellBranch(
            navigatorKey: _homeNavigatorKey,
            routes: [
              GoRoute(
                path: '/home',
                builder: (context, state) => const HomeScreen(),
              ),
            ],
          ),

          // Branch 2 – Learn
          StatefulShellBranch(
            navigatorKey: _learnNavigatorKey,
            routes: [
              GoRoute(
                path: '/learn',
                builder: (context, state) => const ModuleListScreen(),
                routes: [
                  GoRoute(
                    path: ':moduleId',
                    builder: (context, state) => ModuleDetailScreen(
                      moduleId: state.pathParameters['moduleId']!,
                    ),
                    routes: [
                      GoRoute(
                        path: 'lessons',
                        builder: (context, state) => LessonScreen(
                          moduleId: state.pathParameters['moduleId']!,
                          initialLessonId: state.uri.queryParameters['lessonId'],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),

          // Branch 3 – Practice
          StatefulShellBranch(
            navigatorKey: _practiceNavigatorKey,
            routes: [
              GoRoute(
                path: '/practice',
                builder: (context, state) => const PracticeScreen(),
                routes: [
                  GoRoute(
                    path: 'quiz/:quizId',
                    builder: (context, state) => QuizScreen(
                      quizId: state.pathParameters['quizId']!,
                    ),
                  ),
                ],
              ),
            ],
          ),

          // Branch 4 – More
          StatefulShellBranch(
            navigatorKey: _moreNavigatorKey,
            routes: [
              GoRoute(
                path: '/more',
                builder: (context, state) => const SettingsScreen(),
              ),
            ],
          ),
        ],
      ),

      // ── Standalone routes (no bottom nav) ──────────
      GoRoute(
        path: '/interview',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const InterviewScreen(),
      ),
      GoRoute(
        path: '/projects',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const ProjectsScreen(),
      ),
      GoRoute(
        path: '/resources',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const ResourcesScreen(),
      ),
      GoRoute(
        path: '/search',
        parentNavigatorKey: _rootNavigatorKey,
        pageBuilder: (context, state) => _slideUpPage(state, const SearchScreen()),
      ),
      GoRoute(
        path: '/bookmarks',
        parentNavigatorKey: _rootNavigatorKey,
        pageBuilder: (context, state) => _slideUpPage(state, const BookmarksScreen()),
      ),
      GoRoute(
        path: '/about',
        parentNavigatorKey: _rootNavigatorKey,
        pageBuilder: (context, state) => _slideUpPage(state, const AboutScreen()),
      ),
    ],
  );
  static Page<dynamic> _slideUpPage(GoRouterState state, Widget child) {
    return CustomTransitionPage<void>(
      key: state.pageKey,
      child: child,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return SlideTransition(
          position: animation.drive(
            Tween<Offset>(
              begin: const Offset(0.0, 1.0),
              end: Offset.zero,
            ).chain(CurveTween(curve: Curves.easeInOutCubic)),
          ),
          child: child,
        );
      },
    );
  }
}

// ──────────────────────────────────────────────────────────────────
// Shell scaffold with animated bottom navigation
// ──────────────────────────────────────────────────────────────────

/// Wraps the current branch in a [Scaffold] with a modern bottom nav bar.
class ScaffoldWithNavBar extends StatelessWidget {
  const ScaffoldWithNavBar({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  // Tab metadata
  static const _tabs = <_TabInfo>[
    _TabInfo(icon: Icons.home_rounded, activeIcon: Icons.home_rounded, label: 'Home'),
    _TabInfo(icon: Icons.menu_book_outlined, activeIcon: Icons.menu_book_rounded, label: 'Learn'),
    _TabInfo(icon: Icons.quiz_outlined, activeIcon: Icons.quiz_rounded, label: 'Practice'),
    _TabInfo(icon: Icons.grid_view_outlined, activeIcon: Icons.grid_view_rounded, label: 'More'),
  ];

  void _onTap(int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final primaryColor = theme.colorScheme.primary;

    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: isDark
              ? theme.colorScheme.surface
              : theme.colorScheme.surface,
          boxShadow: [
            if (!isDark)
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.06),
                blurRadius: 12,
                offset: const Offset(0, -2),
              ),
          ],
          border: Border(
            top: BorderSide(
              color: isDark
                  ? Colors.white.withValues(alpha: 0.06)
                  : Colors.black.withValues(alpha: 0.05),
            ),
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: List.generate(_tabs.length, (i) {
                final isActive = i == navigationShell.currentIndex;
                final tab = _tabs[i];

                return Expanded(
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => _onTap(i),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      curve: Curves.easeInOut,
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      decoration: BoxDecoration(
                        color: isActive
                            ? primaryColor.withValues(alpha: 0.1)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          AnimatedSwitcher(
                            duration: const Duration(milliseconds: 200),
                            child: Icon(
                              isActive ? tab.activeIcon : tab.icon,
                              key: ValueKey(isActive),
                              size: 24,
                              color: isActive
                                  ? primaryColor
                                  : theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(height: 3),
                          AnimatedDefaultTextStyle(
                            duration: const Duration(milliseconds: 200),
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: isActive
                                  ? FontWeight.w600
                                  : FontWeight.w400,
                              color: isActive
                                  ? primaryColor
                                  : theme.colorScheme.onSurfaceVariant,
                            ),
                            child: Text(tab.label),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
        ),
      ),
    );
  }
}

/// Small data class for tab metadata.
class _TabInfo {
  const _TabInfo({
    required this.icon,
    required this.activeIcon,
    required this.label,
  });

  final IconData icon;
  final IconData activeIcon;
  final String label;
}
