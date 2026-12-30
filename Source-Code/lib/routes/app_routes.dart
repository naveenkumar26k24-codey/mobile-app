import 'package:flutter/material.dart';

import '../models/authority_report.dart';
import '../models/maintenance_task.dart';
import '../models/signal_sync_role.dart';
import '../screens/activity_screen.dart';
import '../screens/authority_report_management_screen.dart';
import '../screens/authority_report_verification_screen.dart';
import '../screens/camera_capture_screen.dart';
import '../screens/citizen_registration_screen.dart';
import '../screens/dashboard_screen.dart';
import '../screens/devices_screen.dart';
import '../screens/location_selection_screen.dart';
import '../screens/maintenance_team_dashboard_screen.dart';
import '../screens/maintenance_task_details_screen.dart';
import '../screens/onboarding_screen.dart';
import '../screens/repair_progress_update_screen.dart';
import '../screens/role_login_screen.dart';
import '../screens/role_selection_screen.dart';
import '../screens/settings_screen.dart';
import '../screens/signal_sync_shell.dart';
import '../screens/splash_screen.dart';
import '../screens/traffic_authority_dashboard_screen.dart';
import '../screens/traffic_signal_report_screen.dart';
import '../screens/welcome_screen.dart';

abstract final class AppRoutes {
  static const splash = '/';
  static const welcome = '/welcome';
  static const onboarding = '/onboarding';
  static const login = '/login';
  static const citizenLogin = '/login/citizen';
  static const trafficAuthorityLogin = '/login/traffic-authority';
  static const maintenanceTeamLogin = '/login/maintenance-team';
  static const citizenRegistration = '/register/citizen';
  static const home = '/home';
  static const overview = '/overview';
  static const devices = '/devices';
  static const activity = '/activity';
  static const settings = '/settings';
  static const trafficSignalReport = '/report-traffic-signal';
  static const cameraCapture = '/capture-signal-photo';
  static const locationSelection = '/select-signal-location';
  static const trafficAuthorityDashboard = '/traffic-authority-dashboard';
  static const authorityReportManagement = '/traffic-authority/reports';
  static const authorityReportVerification =
      '/traffic-authority/reports/verify';
  static const maintenanceTeamDashboard = '/maintenance-team-dashboard';
  static const maintenanceTaskDetails = '/maintenance-team/tasks/details';
  static const repairProgressUpdate = '/maintenance-team/tasks/progress';

  static String loginForRole(SignalSyncRole role) => switch (role) {
        SignalSyncRole.citizen => citizenLogin,
        SignalSyncRole.trafficAuthority => trafficAuthorityLogin,
        SignalSyncRole.maintenanceTeam => maintenanceTeamLogin,
      };

  static Route<dynamic> onGenerateRoute({
    required RouteSettings settings,
    required ThemeMode themeMode,
    required ValueChanged<ThemeMode> onThemeModeChanged,
  }) {
    return PageRouteBuilder<dynamic>(
      settings: settings,
      transitionDuration: const Duration(milliseconds: 380),
      reverseTransitionDuration: const Duration(milliseconds: 280),
      pageBuilder: (context, animation, secondaryAnimation) {
        return switch (settings.name) {
          AppRoutes.splash => const SplashScreen(),
          AppRoutes.welcome => const WelcomeScreen(),
          AppRoutes.onboarding => const OnboardingScreen(),
          AppRoutes.login => const RoleSelectionScreen(),
          AppRoutes.citizenLogin => const RoleLoginScreen(
              role: SignalSyncRole.citizen,
            ),
          AppRoutes.trafficAuthorityLogin => const RoleLoginScreen(
              role: SignalSyncRole.trafficAuthority,
            ),
          AppRoutes.maintenanceTeamLogin => const RoleLoginScreen(
              role: SignalSyncRole.maintenanceTeam,
            ),
          AppRoutes.citizenRegistration => const CitizenRegistrationScreen(),
          AppRoutes.home => SignalSyncShell(
              onOpenSettings: () =>
                  Navigator.of(context).pushNamed(AppRoutes.settings),
              onReportTrafficSignal: () =>
                  Navigator.of(context)
                      .pushNamed(AppRoutes.trafficSignalReport),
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
          AppRoutes.trafficSignalReport => const TrafficSignalReportScreen(),
          AppRoutes.trafficAuthorityDashboard =>
            const TrafficAuthorityDashboardScreen(),
          AppRoutes.authorityReportManagement =>
            const AuthorityReportManagementScreen(),
          AppRoutes.authorityReportVerification =>
            _authorityReportVerificationPage(settings.arguments),
          AppRoutes.maintenanceTeamDashboard =>
            MaintenanceTeamDashboardScreen(
              onOpenTask: (task) {
                Navigator.of(context).pushNamed(
                  AppRoutes.maintenanceTaskDetails,
                  arguments: task,
                );
              },
            ),
          AppRoutes.maintenanceTaskDetails =>
            _maintenanceTaskDetailsPage(settings.arguments, context),
          AppRoutes.repairProgressUpdate =>
            _repairProgressUpdatePage(settings.arguments),
          AppRoutes.cameraCapture => const CameraCaptureScreen(),
          AppRoutes.locationSelection => const LocationSelectionScreen(),
          _ => const _NotFoundScreen(),
        };
      },
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final curved = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
        );
        final position = Tween<Offset>(
          begin: const Offset(0.035, 0),
          end: Offset.zero,
        ).animate(curved);

        return FadeTransition(
          opacity: curved,
          child: SlideTransition(position: position, child: child),
        );
      },
    );
  }

  static Widget _authorityReportVerificationPage(Object? arguments) {
    if (arguments is! AuthorityReport) {
      throw ArgumentError.value(
        arguments,
        'settings.arguments',
        'An authority report is required for verification.',
      );
    }

    return AuthorityReportVerificationScreen(report: arguments);
  }

  static Widget _maintenanceTaskDetailsPage(
    Object? arguments,
    BuildContext context,
  ) {
    if (arguments is! MaintenanceTask) {
      throw ArgumentError.value(
        arguments,
        'settings.arguments',
        'A maintenance task is required to show its details.',
      );
    }

    return MaintenanceTaskDetailsScreen(
      task: arguments,
      onUpdateProgress: (task) {
        Navigator.of(context).pushNamed(
          AppRoutes.repairProgressUpdate,
          arguments: task,
        );
      },
    );
  }

  static Widget _repairProgressUpdatePage(Object? arguments) {
    if (arguments is! MaintenanceTask) {
      throw ArgumentError.value(
        arguments,
        'settings.arguments',
        'A maintenance task is required to update repair progress.',
      );
    }

    return RepairProgressUpdateScreen(task: arguments);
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
