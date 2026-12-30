import 'package:flutter/material.dart';

import '../screens/activity_screen.dart';
import '../screens/dashboard_screen.dart';
import '../screens/devices_screen.dart';
import '../screens/settings_screen.dart';
import '../screens/signal_sync_shell.dart';
import '../screens/splash_screen.dart';
import '../screens/welcome_screen.dart';

abstract final class AppRoutes {
  static const splash = '/';
  static const welcome = '/welcome';
  static const home = '/home';
  static const overview = '/overview';
  static const devices = '/devices';
  static const activity = '/activity';
  static const settings = '/settings';

  static Route<void> onGenerateRoute({
    required RouteSettings settings,
    required ThemeMode themeMode,
    required ValueChanged<ThemeMode> onThemeModeChanged,
  }) {
    return MaterialPageRoute<void>(
      builder: (context) => switch (settings.name) {
        AppRoutes.splash => const SplashScreen(),
        AppRoutes.welcome => const WelcomeScreen(),
        AppRoutes.home => SignalSyncShell(
            themeMode: themeMode,
            onThemeModeChanged: onThemeModeChanged,
          ),
        AppRoutes.overview => DashboardScreen(
            onSeeAllActivity: () =>
                Navigator.of(context).pushNamed(AppRoutes.activity),
          ),
        AppRoutes.devices => const DevicesScreen(),
        AppRoutes.activity => const ActivityScreen(),
        AppRoutes.settings => SettingsScreen(
            themeMode: themeMode,
            onThemeModeChanged: onThemeModeChanged,
          ),
        _ => const _NotFoundScreen(),
      },
      settings: settings,
    );
  }
}

class _NotFoundScreen extends StatelessWidget {
  const _NotFoundScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Page not found')),
      body: const Center(child: Text('This SignalSync page does not exist.')),
    );
  }
}
