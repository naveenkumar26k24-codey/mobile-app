import 'package:flutter/material.dart';

import '../routes/app_routes.dart';
import '../themes/app_spacing.dart';
import '../widgets/signal_sync_logo.dart';
import '../widgets/traffic_report_illustration.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth >= 800;
            final illustration = TrafficReportIllustration(
              kind: TrafficIllustrationKind.signal,
              height: isWide ? 340 : 230,
            );
            final introduction = _WelcomeIntroduction(colors: colors);

            return SingleChildScrollView(
              padding: EdgeInsets.all(
                isWide ? AppSpacing.xLarge : AppSpacing.large,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1080),
                  child: isWide
                      ? Row(
                          children: [
                            Expanded(child: illustration),
                            const SizedBox(width: AppSpacing.xLarge),
                            Expanded(child: introduction),
                          ],
                        )
                      : Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            illustration,
                            const SizedBox(height: AppSpacing.xLarge),
                            introduction,
                          ],
                        ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _WelcomeIntroduction extends StatelessWidget {
  const _WelcomeIntroduction({required this.colors});

  final ColorScheme colors;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const SignalSyncLogo(size: 38),
            const SizedBox(width: AppSpacing.small),
            Text(
              'SignalSync',
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.xLarge),
        Text(
          'CITIZEN-POWERED STREET SAFETY',
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: colors.secondary,
                letterSpacing: 1.2,
              ),
        ),
        const SizedBox(height: AppSpacing.small),
        Text(
          'See a broken signal?\nHelp get it noticed.',
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.w800,
                height: 1.12,
              ),
        ),
        const SizedBox(height: AppSpacing.standard),
        Text(
          'Report a traffic light that is out, stuck, or damaged. Add where it is and what you saw so the issue is easier to understand.',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: colors.onSurfaceVariant,
                height: 1.5,
              ),
        ),
        const SizedBox(height: AppSpacing.large),
        SizedBox(
          width: double.infinity,
          child: FilledButton.icon(
            onPressed: () =>
                Navigator.of(context).pushNamed(AppRoutes.onboarding),
            icon: const Icon(Icons.arrow_forward_rounded),
            label: const Text('Get Started'),
          ),
        ),
        const SizedBox(height: AppSpacing.small),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton(
            onPressed: () => Navigator.of(context).pushNamed(AppRoutes.login),
            child: const Text('Login'),
          ),
        ),
        const SizedBox(height: AppSpacing.standard),
        Center(
          child: Text(
            'Preview only · Reports are not submitted',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
          ),
        ),
      ],
    );
  }
}
