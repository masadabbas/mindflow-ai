import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../features/home/home_screen.dart';
import '../../features/settings/settings_screen.dart';
import '../../features/tasks/tasks_screen.dart';
import '../../features/record/record_screen.dart';
import '../../features/calendar/calendar_screen.dart';
import '../constants/string_constants.dart';

class AppRouter {
  AppRouter._();

  static final GlobalKey<NavigatorState> _rootNavigatorKey =
      GlobalKey<NavigatorState>(debugLabel: 'root');
  static final GlobalKey<NavigatorState> _shellNavigatorKey =
      GlobalKey<NavigatorState>(debugLabel: 'shell');

  static const String home = '/';
  static const String tasks = '/tasks';
  static const String record = '/record';
  static const String calendar = '/calendar';
  static const String settings = '/settings';

  static final GoRouter router = GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: home,
    routes: [
      ShellRoute(
        navigatorKey: _shellNavigatorKey,
        builder: (context, state, child) => _BottomNavigationScaffold(
          child: child,
        ),
        routes: [
          GoRoute(
            path: home,
            pageBuilder: (context, state) => _buildPage(
              child: const HomeScreen(),
              state: state,
            ),
          ),
          GoRoute(
            path: tasks,
            pageBuilder: (context, state) => _buildPage(
              child: const TasksScreen(),
              state: state,
            ),
          ),
          GoRoute(
            path: record,
            pageBuilder: (context, state) => _buildPage(
              child: const RecordScreen(),
              state: state,
            ),
          ),
          GoRoute(
            path: calendar,
            pageBuilder: (context, state) => _buildPage(
              child: const CalendarScreen(),
              state: state,
            ),
          ),
          GoRoute(
            path: settings,
            pageBuilder: (context, state) => _buildPage(
              child: const SettingsScreen(),
              state: state,
            ),
          ),
        ],
      ),
    ],
  );

  static CustomTransitionPage _buildPage({
    required Widget child,
    required GoRouterState state,
  }) {
    return CustomTransitionPage(
      key: state.pageKey,
      child: child,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(
          opacity: animation,
          child: child,
        );
      },
      transitionDuration: const Duration(milliseconds: 250),
    );
  }
}

class _BottomNavigationScaffold extends StatefulWidget {
  final Widget child;

  const _BottomNavigationScaffold({required this.child});

  @override
  State<_BottomNavigationScaffold> createState() =>
      _BottomNavigationScaffoldState();
}

class _BottomNavigationScaffoldState
    extends State<_BottomNavigationScaffold> {
  int _currentIndex = 0;

  static const List<String> _routes = [
    AppRouter.home,
    AppRouter.tasks,
    AppRouter.record,
    AppRouter.calendar,
    AppRouter.settings,
  ];

  static const List<BottomNavigationItem> _navItems = [
    BottomNavigationItem(
      icon: Icons.home_rounded,
      activeIcon: Icons.home_rounded,
      label: StringConstants.navHome,
    ),
    BottomNavigationItem(
      icon: Icons.check_circle_outline_rounded,
      activeIcon: Icons.check_circle_rounded,
      label: StringConstants.navTasks,
    ),
    BottomNavigationItem(
      icon: Icons.mic_none_rounded,
      activeIcon: Icons.mic_rounded,
      label: StringConstants.navRecord,
    ),
    BottomNavigationItem(
      icon: Icons.calendar_month_outlined,
      activeIcon: Icons.calendar_month_rounded,
      label: StringConstants.navCalendar,
    ),
    BottomNavigationItem(
      icon: Icons.settings_outlined,
      activeIcon: Icons.settings_rounded,
      label: StringConstants.navSettings,
    ),
  ];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _updateIndex(context);
  }

  void _updateIndex(BuildContext context) {
    final location = GoRouterState.of(context).uri.toString();
    final index = _routes.indexWhere((route) => location == route);
    if (index != -1 && index != _currentIndex) {
      _currentIndex = index;
    }
  }

  void _onItemTapped(int index) {
    if (index == _currentIndex) return;
    setState(() => _currentIndex = index);
    context.go(_routes[index]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 250),
        child: KeyedSubtree(
          key: ValueKey(_currentIndex),
          child: widget.child,
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: _onItemTapped,
        animationDuration: const Duration(milliseconds: 400),
        destinations: _navItems
            .map(
              (item) => NavigationDestination(
                icon: Icon(item.icon),
                selectedIcon: Icon(item.activeIcon),
                label: item.label,
              ),
            )
            .toList(),
      ),
    );
  }
}

class BottomNavigationItem {
  final IconData icon;
  final IconData activeIcon;
  final String label;

  const BottomNavigationItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
  });
}
