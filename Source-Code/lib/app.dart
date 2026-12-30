import 'package:flutter/material.dart';

import 'routes/app_routes.dart';
import 'themes/app_theme.dart';

class SignalSyncApp extends StatefulWidget {
  const SignalSyncApp({super.key});

  @override
  State<SignalSyncApp> createState() => _SignalSyncAppState();
}

class _SignalSyncAppState extends State<SignalSyncApp> {
  ThemeMode _themeMode = ThemeMode.system;

  void _updateThemeMode(ThemeMode mode) {
    setState(() => _themeMode = mode);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SignalSync',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: _themeMode,
      initialRoute: AppRoutes.splash,
      onGenerateRoute: (settings) => AppRoutes.onGenerateRoute(
        settings: settings,
        themeMode: _themeMode,
        onThemeModeChanged: _updateThemeMode,
      ),
    );
  }
}
