import 'package:flutter/material.dart';

import '../themes/app_spacing.dart';
import '../widgets/page_frame.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({
    super.key,
    required this.themeMode,
    required this.onThemeModeChanged,
  });

  final ThemeMode themeMode;
  final ValueChanged<ThemeMode> onThemeModeChanged;

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _syncOnWifi = true;
  bool _notifyOnCompletion = true;

  @override
  Widget build(BuildContext context) {
    return PageFrame(
      maxWidth: 960,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton.icon(
              onPressed: () => Navigator.of(context).maybePop(),
              icon: const Icon(Icons.arrow_back_rounded),
              label: const Text('Back to profile'),
            ),
          ),
          const SectionHeader(
            eyebrow: 'PREFERENCES',
            title: 'Settings',
            subtitle: 'Make SignalSync work the way you like.',
          ),
          const SizedBox(height: AppSpacing.large),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.standard),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Appearance',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: AppSpacing.xSmall),
                  Text(
                    'Choose Material 3 light, dark, or system theme.',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                  ),
                  const SizedBox(height: AppSpacing.medium),
                  SizedBox(
                    width: double.infinity,
                    child: SegmentedButton<ThemeMode>(
                      segments: const [
                        ButtonSegment(
                          value: ThemeMode.system,
                          label: Text('System'),
                          icon: Icon(Icons.brightness_auto_rounded),
                        ),
                        ButtonSegment(
                          value: ThemeMode.light,
                          label: Text('Light'),
                          icon: Icon(Icons.light_mode_rounded),
                        ),
                        ButtonSegment(
                          value: ThemeMode.dark,
                          label: Text('Dark'),
                          icon: Icon(Icons.dark_mode_rounded),
                        ),
                      ],
                      selected: {widget.themeMode},
                      onSelectionChanged: (selection) =>
                          widget.onThemeModeChanged(selection.first),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.standard),
          Card(
            child: Column(
              children: [
                SwitchListTile(
                  value: _syncOnWifi,
                  onChanged: (value) => setState(() => _syncOnWifi = value),
                  title: const Text('Sync on Wi-Fi only'),
                  subtitle: const Text('Save mobile data while syncing'),
                ),
                const Divider(height: 1, indent: 16, endIndent: 16),
                SwitchListTile(
                  value: _notifyOnCompletion,
                  onChanged: (value) =>
                      setState(() => _notifyOnCompletion = value),
                  title: const Text('Sync notifications'),
                  subtitle: const Text('Get notified when a sync completes'),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.standard),
          Card(
            child: ListTile(
              leading: const Icon(Icons.info_outline_rounded),
              title: const Text('About SignalSync'),
              subtitle: const Text('Version 1.0.0 · Frontend demo'),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () => showAboutDialog(
                context: context,
                applicationName: 'SignalSync',
                applicationVersion: '1.0.0',
                applicationLegalese: 'Frontend-only demo',
              ),
            ),
          ),
        ],
      ),
    );
  }
}
