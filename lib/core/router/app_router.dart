import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/app_colors.dart';
import '../../features/diagnostics/presentation/diagnostics_screen.dart';
import '../../features/scanning/presentation/scan_screen.dart';
import '../../features/mapping/presentation/mapping_screen.dart';
import '../../features/router_advisor/presentation/advisor_screen.dart';
import '../../features/history/presentation/history_screen.dart';
import '../../features/router_advisor/presentation/comparison_screen.dart';
import '../../features/router_advisor/presentation/glossary_screen.dart';
import '../../shared/widgets/permission_explainer_screen.dart';

final routerProvider = Provider<GoRouter>((ref) => GoRouter(
      initialLocation: '/diagnostics',
      routes: [
        ShellRoute(
          builder: (context, state, child) => AppShell(child: child),
          routes: [
            GoRoute(
              path: '/diagnostics',
              builder: (_, __) => const DiagnosticsScreen(),
            ),
            GoRoute(
              path: '/scan',
              builder: (_, __) => const ScanScreen(),
            ),
            GoRoute(
              path: '/mapping',
              builder: (_, __) => const MappingScreen(),
            ),
            GoRoute(
              path: '/advisor',
              builder: (_, __) => const AdvisorScreen(),
            ),
            GoRoute(
              path: '/history',
              builder: (_, __) => const HistoryScreen(),
            ),
          ],
        ),
        GoRoute(
          path: '/permission/:type',
          builder: (_, state) => PermissionExplainerScreen(
            type: state.pathParameters['type']!,
          ),
        ),
        GoRoute(
          path: '/comparison',
          builder: (_, __) => const ComparisonScreen(),
        ),
        GoRoute(
          path: '/glossary',
          builder: (_, __) => const GlossaryScreen(),
        ),
      ],
    ));

/// Main navigation shell with bottom NavigationBar.
class AppShell extends StatefulWidget {
  final Widget child;

  const AppShell({super.key, required this.child});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _currentIndex = 0;

  final _routes = const [
    '/diagnostics',
    '/scan',
    '/mapping',
    '/advisor',
    '/history',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: [
          _buildRoute('/diagnostics'),
          _buildRoute('/scan'),
          _buildRoute('/mapping'),
          _buildRoute('/advisor'),
          _buildRoute('/history'),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) {
          setState(() => _currentIndex = index);
          context.go(_routes[index]);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.wifi_outlined),
            selectedIcon: Icon(Icons.wifi),
            label: 'Diagnostics',
          ),
          NavigationDestination(
            icon: Icon(Icons.radar_outlined),
            selectedIcon: Icon(Icons.radar),
            label: 'Scan',
          ),
          NavigationDestination(
            icon: Icon(Icons.map_outlined),
            selectedIcon: Icon(Icons.map),
            label: 'Map',
          ),
          NavigationDestination(
            icon: Icon(Icons.router_outlined),
            selectedIcon: Icon(Icons.router),
            label: 'Advisor',
          ),
          NavigationDestination(
            icon: Icon(Icons.history_outlined),
            selectedIcon: Icon(Icons.history),
            label: 'History',
          ),
        ],
      ),
    );
  }

  Widget _buildRoute(String path) {
    switch (path) {
      case '/diagnostics':
        return const DiagnosticsScreen();
      case '/scan':
        return const ScanScreen();
      case '/mapping':
        return const MappingScreen();
      case '/advisor':
        return const AdvisorScreen();
      case '/history':
        return const HistoryScreen();
      default:
        return const DiagnosticsScreen();
    }
  }
}
