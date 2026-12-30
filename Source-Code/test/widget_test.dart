import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:signal_sync/app.dart';
import 'package:signal_sync/models/signal_sync_role.dart';
import 'package:signal_sync/routes/app_routes.dart';
import 'package:signal_sync/screens/role_login_screen.dart';
import 'package:signal_sync/screens/role_selection_screen.dart';
import 'package:signal_sync/themes/app_colors.dart';

Future<void> _launchDashboard(WidgetTester tester) async {
  await tester.pumpWidget(const SignalSyncApp());
  await tester.pump(const Duration(seconds: 3));
  await tester.pumpAndSettle();
  await tester.tap(find.text('Get Started'));
  await tester.pumpAndSettle();
  await tester.tap(find.text('Skip'));
  await tester.pumpAndSettle();
}

void _expectMetricValue(
  WidgetTester tester,
  String label,
  String value,
) {
  final metricCard = find
      .ancestor(
        of: find.text(label),
        matching: find.byType(Card),
      )
      .first;
  expect(
    find.descendant(of: metricCard, matching: find.text(value)),
    findsOneWidget,
  );
}

void main() {
  testWidgets('splash automatically opens traffic-safety welcome',
      (tester) async {
    await tester.pumpWidget(const SignalSyncApp());

    expect(find.text('STAY CONNECTED. STAY READY.'), findsOneWidget);
    expect(find.byType(LinearProgressIndicator), findsOneWidget);
    expect(find.text('CITIZEN-POWERED STREET SAFETY'), findsNothing);

    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();

    expect(find.text('CITIZEN-POWERED STREET SAFETY'), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);
    expect(find.text('Login'), findsOneWidget);
  });

  testWidgets('welcome starts the illustrated onboarding flow',
      (tester) async {
    await tester.pumpWidget(const SignalSyncApp());
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();
    expect(find.text('Spot a signal problem'), findsOneWidget);

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('Pinpoint the location'), findsOneWidget);

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('Follow the progress'), findsOneWidget);
    expect(find.text('Continue'), findsOneWidget);

    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.text('All systems in sync'), findsOneWidget);
  });

  testWidgets('welcome Login opens the role selection screen', (tester) async {
    await tester.pumpWidget(const SignalSyncApp());
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Login'));
    await tester.pumpAndSettle();

    expect(find.text('CHOOSE YOUR ROLE'), findsOneWidget);
    expect(find.text('Citizen'), findsOneWidget);
    expect(find.text('Traffic Authority'), findsOneWidget);
    expect(find.text('Maintenance Team'), findsOneWidget);
  });

  testWidgets('each role opens its matching login screen', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: const RoleSelectionScreen(),
        onGenerateRoute: (settings) => AppRoutes.onGenerateRoute(
          settings: settings,
          themeMode: ThemeMode.system,
          onThemeModeChanged: (_) {},
        ),
      ),
    );

    for (final role in SignalSyncRole.values) {
      await tester.tap(find.text(role.title));
      await tester.pumpAndSettle();

      expect(find.text(role.signInTitle), findsOneWidget);
      expect(find.text(role.accountLabel), findsOneWidget);
      expect(find.text('Login'), findsOneWidget);

      await tester.tap(find.byTooltip('Back to role selection'));
      await tester.pumpAndSettle();
    }
  });

  testWidgets('traffic authority can preview the sample operations dashboard',
      (tester) async {
    await tester.view.setPhysicalSize(const Size(390, 844));
    await tester.view.setDevicePixelRatio(1);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        home: const RoleLoginScreen(role: SignalSyncRole.trafficAuthority),
        onGenerateRoute: (settings) => AppRoutes.onGenerateRoute(
          settings: settings,
          themeMode: ThemeMode.system,
          onThemeModeChanged: (_) {},
        ),
      ),
    );

    final previewButton = find.text('Preview sample dashboard');
    await tester.ensureVisible(previewButton);
    await tester.tap(previewButton);
    await tester.pumpAndSettle();

    expect(find.text('Traffic Authority Dashboard'), findsOneWidget);
    expect(find.text('Total reports'), findsOneWidget);
    expect(find.text('Pending reports'), findsOneWidget);
    expect(find.text('Verified reports'), findsOneWidget);
    expect(find.text('Assigned reports'), findsOneWidget);
    expect(find.text('Resolved reports'), findsOneWidget);
    _expectMetricValue(tester, 'Total reports', '10');
    _expectMetricValue(tester, 'Pending reports', '3');
    _expectMetricValue(tester, 'Verified reports', '2');
    _expectMetricValue(tester, 'Assigned reports', '2');
    _expectMetricValue(tester, 'Resolved reports', '3');
    expect(find.text('Reports by status'), findsOneWidget);
    expect(find.text('Weekly report volume'), findsOneWidget);
    expect(find.text('Recent reports'), findsOneWidget);
    expect(find.text('SS-3021'), findsOneWidget);

    await tester.ensureVisible(find.text('Manage reports'));
    await tester.tap(find.text('Manage reports'));
    await tester.pumpAndSettle();
    expect(find.text('Report management'), findsOneWidget);
    expect(find.text('Submitted reports'), findsOneWidget);
    expect(find.byKey(const ValueKey('authority-report-search')), findsOneWidget);
    expect(find.text('10 reports'), findsOneWidget);

    final firstReport = find.text('SS-3021');
    await tester.ensureVisible(firstReport);
    await tester.tap(firstReport);
    await tester.pumpAndSettle();
    expect(find.text('SIG-4412'), findsOneWidget);
    expect(find.text('Taylor Morgan'), findsOneWidget);
    expect(
      find.text('Awaiting the first authority review.'),
      findsOneWidget,
    );
    expect(
      find.text(
        'The signal stays red through multiple cycles, even when the cross street is clear.',
      ),
      findsOneWidget,
    );
    await tester.ensureVisible(find.text('SAMPLE IMAGE'));
    await tester.tap(find.text('SAMPLE IMAGE'));
    await tester.pumpAndSettle();
    expect(find.text('Sample image preview only.'), findsOneWidget);
    await tester.tap(find.text('Close'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Verify or reject report'));
    await tester.tap(find.text('Verify or reject report'));
    await tester.pumpAndSettle();
    expect(find.text('Verify report'), findsOneWidget);
    expect(find.text('Citizen photo'), findsOneWidget);
    expect(find.text('Main Street & 4th Avenue'), findsOneWidget);
    expect(find.text('Springfield, IL'), findsOneWidget);
    expect(find.text('Citizen description'), findsOneWidget);

    final reviewRemarks = find.byKey(
      const ValueKey('authority-review-remarks'),
    );
    await tester.ensureVisible(reviewRemarks);
    await tester.enterText(reviewRemarks, 'Please confirm the cycle timing.');
    await tester.ensureVisible(find.text('Reject'));
    await tester.tap(find.text('Reject'));
    await tester.pumpAndSettle();
    expect(find.text('Reject this report?'), findsOneWidget);
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Verify'));
    await tester.tap(find.text('Verify'));
    await tester.pumpAndSettle();
    expect(find.text('Verify this report?'), findsOneWidget);
    expect(
      find.text('Remarks: Please confirm the cycle timing.'),
      findsOneWidget,
    );
    await tester.tap(find.text('Confirm verification'));
    await tester.pumpAndSettle();
    expect(find.text('Demo verification complete'), findsOneWidget);
    await tester.tap(find.text('Back to reports'));
    await tester.pumpAndSettle();

    final reportSearch = find.byKey(
      const ValueKey('authority-report-search'),
    );
    await tester.ensureVisible(reportSearch);
    await tester.enterText(reportSearch, 'SIG-3795');
    await tester.pumpAndSettle();
    expect(find.text('SS-3020'), findsOneWidget);
    expect(find.text('SS-3021'), findsNothing);
    await tester.enterText(reportSearch, '');
    await tester.pumpAndSettle();

    final statusFilters = find.byKey(
      const ValueKey('authority-report-status-filters'),
    );
    final verifiedFilter = find.descendant(
      of: statusFilters,
      matching: find.text('Verified'),
    );
    await tester.ensureVisible(verifiedFilter);
    await tester.tap(verifiedFilter);
    await tester.pumpAndSettle();
    expect(find.text('SS-3020'), findsOneWidget);
    expect(find.text('SS-3016'), findsOneWidget);
    expect(find.text('SS-3021'), findsNothing);

    await tester.tap(find.byKey(
      const ValueKey('authority-report-fault-filter'),
    ));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Light is out'));
    await tester.pumpAndSettle();
    expect(find.text('No reports match your filters'), findsOneWidget);
    await tester.ensureVisible(find.text('Clear filters'));
    await tester.tap(find.text('Clear filters'));
    await tester.pumpAndSettle();
    expect(find.text('10 reports'), findsOneWidget);
  });

  testWidgets('maintenance team dashboard shows task lists and navigation',
      (tester) async {
    await tester.view.setPhysicalSize(const Size(390, 844));
    await tester.view.setDevicePixelRatio(1);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        home: const RoleLoginScreen(role: SignalSyncRole.maintenanceTeam),
        onGenerateRoute: (settings) => AppRoutes.onGenerateRoute(
          settings: settings,
          themeMode: ThemeMode.system,
          onThemeModeChanged: (_) {},
        ),
      ),
    );

    final previewButton = find.text('Preview sample dashboard');
    await tester.ensureVisible(previewButton);
    await tester.tap(previewButton);
    await tester.pumpAndSettle();

    expect(find.text('Maintenance Team Dashboard'), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.byType(NavigationRail), findsNothing);
    _expectMetricValue(tester, 'Assigned tasks', '3');
    _expectMetricValue(tester, 'Pending repairs', '2');
    _expectMetricValue(tester, 'Ongoing repairs', '2');
    _expectMetricValue(tester, 'Completed repairs', '3');
    expect(find.text('Assigned tasks'), findsWidgets);
    expect(find.text('Pending repairs'), findsWidgets);
    expect(find.text('Ongoing repairs'), findsWidgets);
    expect(find.text('Completed repairs'), findsWidgets);

    await tester.tap(
      find.descendant(
        of: find.byType(NavigationBar),
        matching: find.text('Tasks'),
      ),
    );
    await tester.pumpAndSettle();
    expect(
      find.byKey(const ValueKey('maintenance-task-search')),
      findsOneWidget,
    );
    final statusFilters = find.byKey(
      const ValueKey('maintenance-task-status-filters'),
    );
    final ongoingFilter = find.descendant(
      of: statusFilters,
      matching: find.text('Ongoing'),
    );
    await tester.ensureVisible(ongoingFilter);
    await tester.tap(ongoingFilter);
    await tester.pumpAndSettle();
    expect(find.text('MT-2184'), findsOneWidget);
    expect(find.text('MT-2178'), findsOneWidget);
    expect(find.text('MT-2193'), findsNothing);

    await tester.enterText(
      find.byKey(const ValueKey('maintenance-task-search')),
      'MT-2184',
    );
    await tester.pumpAndSettle();
    expect(find.text('MT-2184'), findsOneWidget);
    expect(find.text('MT-2178'), findsNothing);

    await tester.tap(
      find.descendant(
        of: find.byType(NavigationBar),
        matching: find.text('Team'),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Signal Response Crew'), findsOneWidget);
    expect(find.text('Jordan Patel'), findsOneWidget);
  });

  testWidgets('maintenance task details show report data and demo navigation',
      (tester) async {
    await tester.view.setPhysicalSize(const Size(390, 844));
    await tester.view.setDevicePixelRatio(1);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        home: const RoleLoginScreen(role: SignalSyncRole.maintenanceTeam),
        onGenerateRoute: (settings) => AppRoutes.onGenerateRoute(
          settings: settings,
          themeMode: ThemeMode.system,
          onThemeModeChanged: (_) {},
        ),
      ),
    );

    await tester.ensureVisible(find.text('Preview sample dashboard'));
    await tester.tap(find.text('Preview sample dashboard'));
    await tester.pumpAndSettle();
    final firstTask = find.text('MT-2204');
    await tester.ensureVisible(firstTask);
    await tester.tap(firstTask);
    await tester.pumpAndSettle();
    final openDetails = find.text('Open task details');
    await tester.ensureVisible(openDetails);
    await tester.tap(openDetails);
    await tester.pumpAndSettle();

    expect(find.text('Report details'), findsOneWidget);
    expect(find.text('Report ID'), findsOneWidget);
    expect(find.text('SS-3024'), findsOneWidget);
    expect(find.text('Broadway & 7th Street'), findsWidgets);
    expect(find.text('Fault category'), findsOneWidget);
    expect(find.text('Signal not changing'), findsWidgets);
    expect(
      find.text(
        'The eastbound signal is stuck on red during the morning peak.',
      ),
      findsOneWidget,
    );
    expect(find.text('Original report photograph'), findsOneWidget);
    expect(
      find.text('Sample photo of the Broadway and 7th Street signal'),
      findsOneWidget,
    );
    expect(find.text('Authority remarks'), findsOneWidget);
    expect(
      find.text(
        'Report verified. Inspect the controller and detector loop first.',
      ),
      findsOneWidget,
    );

    final navigateButton = find.text('Navigate to location');
    await tester.ensureVisible(navigateButton);
    await tester.tap(navigateButton);
    await tester.pumpAndSettle();
    expect(find.text('Navigation preview'), findsOneWidget);
    expect(
      find.text(
        'Directions to Broadway & 7th Street, Springfield, IL are not '
        'connected in this demo.',
      ),
      findsOneWidget,
    );
    await tester.tap(find.text('Got it'));
    await tester.pumpAndSettle();
    expect(find.text('Maintenance task'), findsOneWidget);

    final updateProgressButton = find.text('Update repair progress');
    await tester.ensureVisible(updateProgressButton);
    await tester.tap(updateProgressButton);
    await tester.pumpAndSettle();
    expect(find.text('Update repair progress'), findsOneWidget);
    expect(find.text('Repair status'), findsOneWidget);
    final statusOptions = find.byKey(
      const ValueKey('repair-progress-status'),
    );
    expect(
      find.descendant(of: statusOptions, matching: find.text('Assigned')),
      findsOneWidget,
    );
    expect(
      find.descendant(of: statusOptions, matching: find.text('In Progress')),
      findsOneWidget,
    );
    final resolvedOption = find.descendant(
      of: statusOptions,
      matching: find.text('Resolved'),
    );
    await tester.ensureVisible(resolvedOption);
    await tester.tap(resolvedOption);
    await tester.pumpAndSettle();

    final repairNotes = find.byKey(
      const ValueKey('repair-progress-notes'),
    );
    await tester.ensureVisible(repairNotes);
    await tester.enterText(repairNotes, 'Replaced lamp and tested all cycles.');
    expect(find.text('After-repair photo preview'), findsOneWidget);
    expect(
      find.text('Sample preview only; photo capture and upload are not connected.'),
      findsOneWidget,
    );

    final completeRepairButton = find.text('Complete repair');
    await tester.ensureVisible(completeRepairButton);
    await tester.tap(completeRepairButton);
    await tester.pumpAndSettle();
    expect(find.text('Confirm repair completion?'), findsOneWidget);
    expect(
      find.text('Repair notes: Replaced lamp and tested all cycles.'),
      findsOneWidget,
    );
    expect(
      find.text('A sample after-repair photo preview is included.'),
      findsOneWidget,
    );
    await tester.tap(find.text('Confirm completion'));
    await tester.pumpAndSettle();
    expect(
      find.text('Demo repair update confirmed; no changes were saved.'),
      findsOneWidget,
    );
  });

  testWidgets('login validates fields and handles demo actions locally',
      (tester) async {
    await tester.view.setPhysicalSize(const Size(390, 844));
    await tester.view.setDevicePixelRatio(1);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(
        home: RoleLoginScreen(role: SignalSyncRole.citizen),
      ),
    );

    await tester.tap(find.text('Login'));
    await tester.pumpAndSettle();
    expect(find.text('Enter your email address.'), findsOneWidget);
    expect(find.text('Enter your password.'), findsOneWidget);

    await tester.enterText(
      find.byType(TextFormField).first,
      'not-an-email',
    );
    await tester.enterText(
      find.byKey(const ValueKey('login-password')),
      'short',
    );
    await tester.tap(find.text('Login'));
    await tester.pumpAndSettle();
    expect(find.text('Enter a valid email address.'), findsOneWidget);
    expect(find.text('Use at least 8 characters.'), findsOneWidget);

    await tester.tap(find.byTooltip('Show password'));
    await tester.pumpAndSettle();
    expect(
      tester.widget<TextFormField>(
        find.byKey(const ValueKey('login-password')),
      ).obscureText,
      isFalse,
    );

    await tester.enterText(find.byType(TextFormField).first, 'citizen@example.org');
    await tester.enterText(
      find.byKey(const ValueKey('login-password')),
      'SafeSignal123',
    );
    await tester.tap(find.text('Login'));
    await tester.pumpAndSettle();
    expect(
      find.text('Demo login unavailable: authentication is not connected.'),
      findsOneWidget,
    );

    await tester.ensureVisible(find.text('Forgot password?'));
    await tester.tap(find.text('Forgot password?'));
    await tester.pumpAndSettle();
    expect(
      find.text('Password reset is demo-only; no email was sent.'),
      findsOneWidget,
    );
  });

  testWidgets('citizen registration validates and shows local success dialog',
      (tester) async {
    await tester.view.setPhysicalSize(const Size(390, 844));
    await tester.view.setDevicePixelRatio(1);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        home: const RoleLoginScreen(role: SignalSyncRole.citizen),
        onGenerateRoute: (settings) => AppRoutes.onGenerateRoute(
          settings: settings,
          themeMode: ThemeMode.system,
          onThemeModeChanged: (_) {},
        ),
      ),
    );

    await tester.ensureVisible(find.text('Create account'));
    await tester.tap(find.text('Create account'));
    await tester.pumpAndSettle();
    expect(find.text('Create your citizen account'), findsOneWidget);

    await tester.ensureVisible(find.text('Create account').last);
    await tester.tap(find.text('Create account').last);
    await tester.pumpAndSettle();
    expect(find.text('Enter your name.'), findsOneWidget);
    expect(find.text('Enter your email address.'), findsOneWidget);
    expect(find.text('Enter your phone number.'), findsOneWidget);
    expect(find.text('Create a password.'), findsOneWidget);
    expect(find.text('Confirm your password.'), findsOneWidget);

    final invalidValues = <String, String>{
      'registration-name': 'Taylor Citizen',
      'registration-email': 'not-an-email',
      'registration-phone': '123',
      'registration-password': 'short',
      'registration-confirm-password': 'different',
    };
    for (final entry in invalidValues.entries) {
      final field = find.byKey(ValueKey(entry.key));
      await tester.ensureVisible(field);
      await tester.enterText(field, entry.value);
    }
    await tester.ensureVisible(find.text('Create account').last);
    await tester.tap(find.text('Create account').last);
    await tester.pumpAndSettle();
    expect(find.text('Enter a valid email address.'), findsOneWidget);
    expect(
      find.text('Enter a phone number with 10 to 15 digits.'),
      findsOneWidget,
    );
    expect(find.text('Use at least 8 characters.'), findsOneWidget);
    expect(find.text('Passwords do not match.'), findsOneWidget);

    final values = <String, String>{
      'registration-name': 'Taylor Citizen',
      'registration-email': 'taylor@example.org',
      'registration-phone': '+1 (415) 555-0132',
      'registration-password': 'SafeSignal123',
      'registration-confirm-password': 'SafeSignal123',
    };
    for (final entry in values.entries) {
      final field = find.byKey(ValueKey(entry.key));
      await tester.ensureVisible(field);
      await tester.enterText(field, entry.value);
    }

    await tester.ensureVisible(find.text('Create account').last);
    await tester.tap(find.text('Create account').last);
    await tester.pumpAndSettle();

    expect(find.text('Registration complete'), findsOneWidget);
    expect(
      find.text(
        'Your details passed the form checks. This frontend demo does not create an account or send your information.',
      ),
      findsOneWidget,
    );
  });

  testWidgets('compact Android layout uses bottom navigation bar',
      (tester) async {
    await tester.view.setPhysicalSize(const Size(390, 844));
    await tester.view.setDevicePixelRatio(1);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await _launchDashboard(tester);

    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.byType(NavigationRail), findsNothing);
    expect(find.text('Good morning, Alex'), findsOneWidget);
    expect(find.text('Report Traffic Signal'), findsOneWidget);
    expect(find.text('Track a report'), findsOneWidget);

    await tester.ensureVisible(find.text('Track Report'));
    await tester.tap(find.text('Track Report'));
    await tester.pumpAndSettle();
    expect(find.text('Report tracking'), findsOneWidget);
    expect(find.text('Main Street & 4th Avenue'), findsOneWidget);
    expect(find.text('Submitted'), findsOneWidget);
    expect(find.text('Under review'), findsOneWidget);
    expect(find.text('Verified'), findsOneWidget);
    expect(find.text('Assigned'), findsOneWidget);
    expect(find.text('In progress'), findsOneWidget);
    expect(find.text('Resolved'), findsOneWidget);
    expect(find.text('Dec 30, 2026 · 9:20 AM'), findsOneWidget);
    expect(find.text('Dec 30, 2026 · 10:24 AM'), findsOneWidget);
    expect(
      find.text('A maintenance team has been assigned to this junction.'),
      findsOneWidget,
    );
    await tester.pageBack();
    await tester.pumpAndSettle();

    await tester.tap(find.text('My Reports'));
    await tester.pumpAndSettle();
    expect(find.text('My reports'), findsOneWidget);
    expect(find.text('SS-2048'), findsOneWidget);
    expect(find.text('Team assigned'), findsOneWidget);
    expect(find.text('SAMPLE PHOTO'), findsNWidgets(6));
    expect(find.byKey(const ValueKey('reports-search')), findsOneWidget);
    expect(find.text('6 reports'), findsOneWidget);

    await tester.ensureVisible(find.text('SS-2048'));
    await tester.tap(find.text('SS-2048'));
    await tester.pumpAndSettle();
    expect(find.text('Report tracking'), findsOneWidget);
    expect(find.text('SS-2048'), findsOneWidget);
    expect(find.text('Team assigned'), findsOneWidget);
    expect(find.text('Repair work has not started yet.'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();

    final categoryFilters = find.byKey(
      const ValueKey('reports-category-filters'),
    );
    final lightOutFilter = find.descendant(
      of: categoryFilters,
      matching: find.text('Light is out'),
    );
    await tester.ensureVisible(lightOutFilter);
    await tester.tap(lightOutFilter);
    await tester.pumpAndSettle();
    expect(find.text('SS-2039'), findsOneWidget);
    expect(find.text('SS-2048'), findsNothing);

    final allFilter = find.descendant(
      of: categoryFilters,
      matching: find.text('All'),
    );
    await tester.ensureVisible(allFilter);
    await tester.tap(allFilter);
    await tester.pumpAndSettle();
    final searchField = find.byKey(const ValueKey('reports-search'));
    await tester.ensureVisible(searchField);
    await tester.enterText(searchField, 'Oak Street');
    await tester.pumpAndSettle();
    expect(find.text('SS-2041'), findsOneWidget);
    expect(find.text('SS-2022'), findsOneWidget);
    expect(find.text('SS-2048'), findsNothing);

    await tester.enterText(searchField, 'no matching report');
    await tester.pumpAndSettle();
    expect(find.text('No reports found'), findsOneWidget);
    await tester.ensureVisible(find.text('Clear filters'));
    await tester.tap(find.text('Clear filters'));
    await tester.pumpAndSettle();
    expect(find.text('6 reports'), findsOneWidget);

    await tester.tap(find.text('Notifications'));
    await tester.pumpAndSettle();
    expect(find.text('Notifications'), findsNWidgets(2));
    expect(find.text('A team is on the way'), findsOneWidget);

    await tester.tap(
      find.descendant(
        of: find.byType(NavigationBar),
        matching: find.text('Profile'),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Alex Morgan'), findsOneWidget);

    await tester.tap(find.text('App preferences'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Dark'));
    await tester.pumpAndSettle();
    final materialApp = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(materialApp.themeMode, ThemeMode.dark);
  });

  testWidgets('medium and expanded layouts use a navigation rail',
      (tester) async {
    await tester.view.setPhysicalSize(const Size(960, 800));
    await tester.view.setDevicePixelRatio(1);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await _launchDashboard(tester);

    expect(find.byType(NavigationRail), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);
    expect(find.text('Report Traffic Signal'), findsOneWidget);
  });

  testWidgets('report form validates and manages local photo previews',
      (tester) async {
    await tester.view.setPhysicalSize(const Size(390, 844));
    await tester.view.setDevicePixelRatio(1);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await _launchDashboard(tester);

    await tester.tap(find.text('Report Traffic Signal'));
    await tester.pumpAndSettle();

    expect(find.text('Traffic signal report'), findsOneWidget);
    expect(find.text('Junction name *'), findsOneWidget);
    expect(find.text('Signal ID *'), findsOneWidget);
    expect(find.text('Fault type *'), findsOneWidget);
    expect(find.text('Description *'), findsOneWidget);
    expect(find.text('Date of fault *'), findsOneWidget);
    expect(find.text('Location *'), findsOneWidget);
    expect(find.text('Choose on map'), findsOneWidget);
    expect(find.text('Choose from gallery'), findsOneWidget);
    expect(find.text('Camera demo'), findsOneWidget);

    await tester.ensureVisible(find.text('Choose on map'));
    await tester.tap(find.text('Choose on map'));
    await tester.pumpAndSettle();
    expect(find.text('Choose an intersection'), findsOneWidget);
    expect(find.text('SAMPLE MAP'), findsOneWidget);
    expect(find.text('39.78170'), findsOneWidget);
    await tester.tap(find.byTooltip('Oak Street & 8th Avenue'));
    await tester.pumpAndSettle();
    expect(find.text('Oak Street & 8th Avenue'), findsOneWidget);
    expect(find.text('39.78320'), findsOneWidget);
    await tester.tap(find.text('Use current location'));
    await tester.pumpAndSettle();
    expect(find.text('Sample current location selected.'), findsOneWidget);
    await tester.ensureVisible(find.text('Use this location'));
    await tester.tap(find.text('Use this location'));
    await tester.pumpAndSettle();
    final locationField = find.byKey(const ValueKey('report-location'));
    expect(
      tester.widget<TextFormField>(locationField).controller!.text,
      'Main Street & 4th Avenue, Springfield, IL',
    );
    await tester.enterText(locationField, '');

    await tester.ensureVisible(find.text('Camera demo'));
    await tester.tap(find.text('Camera demo'));
    await tester.pumpAndSettle();
    expect(find.text('Simulated camera · No camera access'), findsOneWidget);
    expect(find.text('Capture'), findsOneWidget);

    await tester.tap(find.byTooltip('Capture photo'));
    await tester.pumpAndSettle();
    expect(find.text('DEMO PHOTO PREVIEW'), findsOneWidget);
    expect(find.text('Retake'), findsOneWidget);
    expect(find.text('Confirm'), findsOneWidget);

    await tester.tap(find.text('Retake'));
    await tester.pumpAndSettle();
    expect(find.text('Capture'), findsOneWidget);
    await tester.tap(find.byTooltip('Capture photo'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Confirm'));
    await tester.pumpAndSettle();
    expect(find.text('Demo capture'), findsOneWidget);
    expect(find.text('1 / 3 selected'), findsOneWidget);
    expect(find.byTooltip('Replace photo'), findsOneWidget);
    expect(find.byTooltip('Remove photo'), findsOneWidget);

    await tester.tap(find.byTooltip('Remove photo'));
    await tester.pumpAndSettle();
    expect(find.text('0 / 3 selected'), findsOneWidget);
    expect(
      find.text(
        'No photos selected yet. Choose from your gallery or use the camera demo.',
      ),
      findsOneWidget,
    );

    await tester.ensureVisible(find.text('Submit report'));
    await tester.tap(find.text('Submit report'));
    await tester.pumpAndSettle();
    expect(find.text('Enter a junction name.'), findsOneWidget);
    expect(find.text('Enter a signal ID.'), findsOneWidget);
    expect(find.text('Choose a fault type.'), findsOneWidget);
    expect(find.text('Describe the signal fault.'), findsOneWidget);
    expect(find.text('Enter a location.'), findsOneWidget);

    final values = <String, String>{
      'report-junction': 'Main Street and 4th Avenue',
      'report-signal-id': 'SIG-1042',
      'report-description':
          'The northbound light stays red after the cross street clears.',
      'report-location': 'Main Street and 4th Avenue, Springfield',
    };
    for (final entry in values.entries) {
      final field = find.byKey(ValueKey(entry.key));
      await tester.ensureVisible(field);
      await tester.enterText(field, entry.value);
    }

    await tester.ensureVisible(find.byKey(const ValueKey('report-fault-type')));
    await tester.tap(find.byKey(const ValueKey('report-fault-type')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Signal not changing').last);
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Submit report'));
    await tester.tap(find.text('Submit report'));
    await tester.pumpAndSettle();
    expect(find.text('Report ready for review'), findsOneWidget);
    expect(
      find.text(
        'Your signal not changing report for Main Street and 4th Avenue passed the form checks. This frontend demo does not send the report or upload photos.',
      ),
      findsOneWidget,
    );
  });

  testWidgets('named routes build the requested screen', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        initialRoute: AppRoutes.devices,
        onGenerateRoute: (settings) => AppRoutes.onGenerateRoute(
          settings: settings,
          themeMode: ThemeMode.system,
          onThemeModeChanged: (_) {},
        ),
      ),
    );

    expect(find.text('Your devices'), findsOneWidget);
  });

  testWidgets('app applies the Material 3 public-safety theme', (tester) async {
    await tester.pumpWidget(const SignalSyncApp());

    final app = tester.widget<MaterialApp>(find.byType(MaterialApp));

    expect(app.theme?.useMaterial3, isTrue);
    expect(app.theme?.colorScheme.primary, AppColors.navy);
    expect(app.darkTheme?.brightness, Brightness.dark);
    expect(app.theme?.cardTheme.shape, isNotNull);
    expect(app.theme?.inputDecorationTheme.focusedBorder, isNotNull);
    expect(
      app.theme?.elevatedButtonTheme.style?.minimumSize?.resolve({})?.height,
      48,
    );
  });
}
