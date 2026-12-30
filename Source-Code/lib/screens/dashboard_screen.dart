import 'package:flutter/material.dart';

import '../models/mock_data.dart';
import '../utils/responsive.dart';
import '../widgets/page_frame.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({
    super.key,
    required this.onSeeAllActivity,
  });

  final VoidCallback onSeeAllActivity;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide =
            Responsive.sizeClassForWidth(constraints.maxWidth) !=
                ScreenSizeClass.compact;

        return PageFrame(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SectionHeader(
                eyebrow: 'YOUR SPACE',
                title: 'Good morning, Alex',
                subtitle: 'Here’s what’s happening across your devices.',
                trailing: CircleAvatar(
                  radius: 23,
                  backgroundColor: colors.primaryContainer,
                  child: Text(
                    'A',
                    style: TextStyle(
                      color: colors.onPrimaryContainer,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 28),
              if (isWide)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Expanded(flex: 6, child: _SyncCard()),
                    const SizedBox(width: 16),
                    Expanded(
                      flex: 4,
                      child: _TipCard(color: colors.secondaryContainer),
                    ),
                  ],
                )
              else ...[
                const _SyncCard(),
                const SizedBox(height: 14),
                _TipCard(color: colors.secondaryContainer),
              ],
              const SizedBox(height: 24),
              Text('Your overview', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: _MetricCard(
                      icon: Icons.devices_rounded,
                      value: '0${MockData.devices.length}',
                      label: 'Devices',
                      footnote: 'All connected',
                      color: colors.primary,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: _MetricCard(
                      icon: Icons.bolt_rounded,
                      value: '98%',
                      label: 'Sync health',
                      footnote: 'Looking great',
                      color: Color(0xFF16876B),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 28),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Recent activity',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  TextButton(
                    onPressed: onSeeAllActivity,
                    child: const Text('See all'),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              for (final item in MockData.activities.take(3))
                _ActivityRow(item: item),
            ],
          ),
        );
      },
    );
  }
}

class _SyncCard extends StatelessWidget {
  const _SyncCard();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Card(
      color: colors.primary,
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Row(
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: colors.onPrimary.withValues(alpha: 0.16),
                borderRadius: BorderRadius.circular(17),
              ),
              child: Icon(Icons.sync_rounded, color: colors.onPrimary),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'All systems in sync',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: colors.onPrimary,
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    'Everything is up to date · Just now',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: colors.onPrimary.withValues(alpha: 0.82),
                        ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Icon(Icons.check_circle_rounded, color: colors.tertiaryContainer),
          ],
        ),
      ),
    );
  }
}

class _TipCard extends StatelessWidget {
  const _TipCard({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    final onSecondaryContainer = Theme.of(context).colorScheme.onSecondaryContainer;
    return Card(
      color: color,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            Icon(
              Icons.lightbulb_outline_rounded,
              color: onSecondaryContainer,
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Stay in the loop',
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          color: onSecondaryContainer,
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Your devices are sharing updates seamlessly.',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: onSecondaryContainer.withValues(alpha: 0.86),
                        ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.icon,
    required this.value,
    required this.label,
    required this.footnote,
    required this.color,
  });

  final IconData icon;
  final String value;
  final String label;
  final String footnote;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color),
            const SizedBox(height: 14),
            Text(
              value,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
            ),
            const SizedBox(height: 2),
            Text(label, style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 4),
            Text(
              footnote,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ActivityRow extends StatelessWidget {
  const _ActivityRow({required this.item});

  final ActivityItem item;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 4),
      leading: CircleAvatar(
        backgroundColor: colors.secondaryContainer,
        child: Icon(
          item.icon,
          size: 20,
          color: colors.onSecondaryContainer,
        ),
      ),
      title: Text(item.title),
      subtitle: Text(item.detail),
      trailing: Text(
        item.shortTime,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: colors.onSurfaceVariant,
            ),
      ),
    );
  }
}
