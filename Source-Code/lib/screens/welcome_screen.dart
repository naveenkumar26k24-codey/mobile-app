import 'package:flutter/material.dart';

import '../routes/app_routes.dart';
import '../themes/app_spacing.dart';
import '../widgets/signal_sync_logo.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(AppSpacing.large),
              child: Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: 520,
                    minHeight: constraints.maxHeight > AppSpacing.large * 2
                        ? constraints.maxHeight - AppSpacing.large * 2
                        : 0,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SignalSyncLogo(size: 88),
                      const SizedBox(height: AppSpacing.xLarge),
                      Text(
                        'Welcome to SignalSync',
                        textAlign: TextAlign.center,
                        style: Theme.of(context)
                            .textTheme
                            .headlineMedium
                            ?.copyWith(fontWeight: FontWeight.w800),
                      ),
                      const SizedBox(height: AppSpacing.small),
                      Text(
                        'Stay connected. Stay ready.',
                        textAlign: TextAlign.center,
                        style: Theme.of(context)
                            .textTheme
                            .titleMedium
                            ?.copyWith(color: colors.secondary),
                      ),
                      const SizedBox(height: AppSpacing.small),
                      Text(
                        'See your connected devices, sync health, and recent activity in one clear view.',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                      ),
                      const SizedBox(height: AppSpacing.xLarge),
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(AppSpacing.standard),
                          child: Row(
                            children: [
                              Container(
                                width: 44,
                                height: 44,
                                decoration: BoxDecoration(
                                  color: colors.secondaryContainer,
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: Icon(
                                  Icons.hub_rounded,
                                  color: colors.onSecondaryContainer,
                                ),
                              ),
                              const SizedBox(width: AppSpacing.medium),
                              Expanded(
                                child: Text(
                                  'Your network, at a glance',
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleSmall
                                      ?.copyWith(fontWeight: FontWeight.w700),
                                ),
                              ),
                              Icon(
                                Icons.check_circle_rounded,
                                color: colors.secondary,
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xLarge),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton.icon(
                          onPressed: () => Navigator.of(context)
                              .pushReplacementNamed(AppRoutes.home),
                          icon: const Icon(Icons.arrow_forward_rounded),
                          label: const Text('Get started'),
                        ),
                      ),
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
