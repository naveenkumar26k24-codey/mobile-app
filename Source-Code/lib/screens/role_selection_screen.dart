import 'package:flutter/material.dart';

import '../models/signal_sync_role.dart';
import '../routes/app_routes.dart';
import '../themes/app_spacing.dart';
import '../widgets/signal_sync_logo.dart';

class RoleSelectionScreen extends StatelessWidget {
  const RoleSelectionScreen({super.key});

  static const _roles = SignalSyncRole.values;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.large),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 720),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      const SignalSyncLogo(size: 42),
                      const SizedBox(width: AppSpacing.small),
                      Text(
                        'SignalSync',
                        style: theme.textTheme.titleLarge,
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xLarge),
                  Text(
                    'CHOOSE YOUR ROLE',
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: theme.colorScheme.secondary,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.small),
                  Text(
                    'How will you use SignalSync?',
                    style: theme.textTheme.headlineSmall,
                  ),
                  const SizedBox(height: AppSpacing.small),
                  Text(
                    'Choose the sign-in that matches how you help keep intersections safe.',
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.large),
                  for (final role in _roles) ...[
                    _RoleCard(
                      role: role,
                      onTap: () => Navigator.of(context)
                          .pushNamed(AppRoutes.loginForRole(role)),
                    ),
                    if (role != _roles.last)
                      const SizedBox(height: AppSpacing.medium),
                  ],
                  const SizedBox(height: AppSpacing.standard),
                  Text(
                    'Frontend preview · Sign-in is not connected',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _RoleCard extends StatelessWidget {
  const _RoleCard({
    required this.role,
    required this.onTap,
  });

  final SignalSyncRole role;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final (icon, background, foreground) = switch (role) {
      SignalSyncRole.citizen => (
          Icons.person_pin_circle_rounded,
          colors.secondaryContainer,
          colors.onSecondaryContainer,
        ),
      SignalSyncRole.trafficAuthority => (
          Icons.account_balance_rounded,
          colors.primaryContainer,
          colors.onPrimaryContainer,
        ),
      SignalSyncRole.maintenanceTeam => (
          Icons.engineering_rounded,
          colors.tertiaryContainer,
          colors.onTertiaryContainer,
        ),
    };

    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.standard),
          child: Row(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: background,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(icon, color: foreground, size: 28),
              ),
              const SizedBox(width: AppSpacing.standard),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      role.title,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: AppSpacing.xSmall),
                    Text(
                      role.description,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.small),
              Icon(Icons.arrow_forward_rounded, color: colors.primary),
            ],
          ),
        ),
      ),
    );
  }
}
