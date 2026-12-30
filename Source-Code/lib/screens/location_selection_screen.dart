import 'package:flutter/material.dart';

import '../dummy_data/signal_sync_data.dart';
import '../models/signal_location.dart';
import '../themes/app_spacing.dart';
import '../widgets/page_frame.dart';

class LocationSelectionScreen extends StatefulWidget {
  const LocationSelectionScreen({super.key});

  @override
  State<LocationSelectionScreen> createState() =>
      _LocationSelectionScreenState();
}

class _LocationSelectionScreenState extends State<LocationSelectionScreen> {
  late SignalLocation _selectedLocation = SignalSyncData.signalLocations.first;

  void _selectLocation(SignalLocation location) {
    setState(() => _selectedLocation = location);
  }

  void _useCurrentLocation() {
    setState(() {
      _selectedLocation = SignalSyncData.signalLocations.first;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Sample current location selected.'),
      ),
    );
  }

  void _confirmLocation() {
    Navigator.of(context).pop(_selectedLocation);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final locations = SignalSyncData.signalLocations;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Select location'),
        leading: IconButton(
          tooltip: 'Back to report',
          onPressed: () => Navigator.of(context).maybePop(),
          icon: const Icon(Icons.arrow_back_rounded),
        ),
      ),
      body: PageFrame(
        maxWidth: 760,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Choose an intersection',
              style: theme.textTheme.headlineSmall,
            ),
            const SizedBox(height: AppSpacing.xSmall),
            Text(
              'Select a sample map pin or use the demo current location.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: AppSpacing.large),
            _SampleMap(
              locations: locations,
              selectedLocation: _selectedLocation,
              onSelectLocation: _selectLocation,
            ),
            const SizedBox(height: AppSpacing.standard),
            _SelectedLocationCard(location: _selectedLocation),
            const SizedBox(height: AppSpacing.standard),
            OutlinedButton.icon(
              onPressed: _useCurrentLocation,
              icon: const Icon(Icons.my_location_rounded),
              label: const Text('Use current location'),
            ),
            const SizedBox(height: AppSpacing.xSmall),
            Text(
              'Demo only · Device GPS is not accessed.',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodySmall?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: AppSpacing.large),
            FilledButton.icon(
              onPressed: _confirmLocation,
              icon: const Icon(Icons.check_rounded),
              label: const Text('Use this location'),
            ),
          ],
        ),
      ),
    );
  }
}

class _SampleMap extends StatelessWidget {
  const _SampleMap({
    required this.locations,
    required this.selectedLocation,
    required this.onSelectLocation,
  });

  final List<SignalLocation> locations;
  final SignalLocation selectedLocation;
  final ValueChanged<SignalLocation> onSelectLocation;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return SizedBox(
      height: 330,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final first = locations[0];
          final second = locations.length > 1 ? locations[1] : locations[0];

          return ClipRRect(
            borderRadius: BorderRadius.circular(22),
            child: Stack(
              fit: StackFit.expand,
              children: [
                DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        colors.secondaryContainer,
                        colors.surfaceContainerLow,
                        colors.primaryContainer,
                      ],
                    ),
                  ),
                ),
                Positioned(
                  left: constraints.maxWidth * 0.08,
                  top: constraints.maxHeight * 0.14,
                  child: _MapBlock(
                    width: constraints.maxWidth * 0.24,
                    height: constraints.maxHeight * 0.16,
                    color: const Color(0xFFB9D2B8),
                    icon: Icons.park_outlined,
                  ),
                ),
                Positioned(
                  right: constraints.maxWidth * 0.08,
                  bottom: constraints.maxHeight * 0.16,
                  child: _MapBlock(
                    width: constraints.maxWidth * 0.20,
                    height: constraints.maxHeight * 0.15,
                    color: const Color(0xFFB9D2B8),
                    icon: Icons.park_outlined,
                  ),
                ),
                Positioned(
                  left: -20,
                  right: -20,
                  top: constraints.maxHeight * 0.36,
                  height: 48,
                  child: const _MapRoad(isHorizontal: true),
                ),
                Positioned(
                  top: -24,
                  bottom: -24,
                  left: constraints.maxWidth * 0.62,
                  width: 48,
                  child: const _MapRoad(isHorizontal: false),
                ),
                Positioned(
                  left: -20,
                  right: -20,
                  bottom: constraints.maxHeight * 0.19,
                  height: 34,
                  child: const _MapRoad(
                    isHorizontal: true,
                    isSecondary: true,
                  ),
                ),
                Positioned(
                  left: constraints.maxWidth * 0.12,
                  top: constraints.maxHeight * 0.68,
                  child: Transform.rotate(
                    angle: -0.22,
                    child: _StreetLabel(
                      text: 'RIVER ROAD',
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ),
                Positioned(
                  top: 16,
                  right: 16,
                  child: _MapBadge(
                    icon: Icons.map_outlined,
                    label: 'SAMPLE MAP',
                  ),
                ),
                Positioned(
                  left: constraints.maxWidth * 0.62 - 24,
                  top: constraints.maxHeight * 0.36 - 24,
                  child: _LocationPin(
                    location: first,
                    isSelected: selectedLocation == first,
                    onTap: () => onSelectLocation(first),
                  ),
                ),
                Positioned(
                  left: constraints.maxWidth * 0.32 - 24,
                  top: constraints.maxHeight * 0.67 - 24,
                  child: _LocationPin(
                    location: second,
                    isSelected: selectedLocation == second,
                    onTap: () => onSelectLocation(second),
                  ),
                ),
                Positioned(
                  left: AppSpacing.medium,
                  right: AppSpacing.medium,
                  bottom: AppSpacing.medium,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.medium,
                      vertical: AppSpacing.small,
                    ),
                    decoration: BoxDecoration(
                      color: colors.surface.withValues(alpha: 0.94),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Text(
                      'Tap a pin to preview a sample junction',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.labelMedium,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _MapBlock extends StatelessWidget {
  const _MapBlock({
    required this.width,
    required this.height,
    required this.color,
    required this.icon,
  });

  final double width;
  final double height;
  final Color color;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Icon(icon, color: const Color(0xFF658566)),
    );
  }
}

class _MapRoad extends StatelessWidget {
  const _MapRoad({
    required this.isHorizontal,
    this.isSecondary = false,
  });

  final bool isHorizontal;
  final bool isSecondary;

  @override
  Widget build(BuildContext context) {
    final road = Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF9F8F1),
        border: Border.symmetric(
          horizontal: BorderSide(
            color: const Color(0xFFB9C1B5).withValues(alpha: 0.6),
            width: 1,
          ),
        ),
      ),
      child: Center(
        child: Container(
          width: isHorizontal ? null : 3,
          height: isHorizontal ? 3 : null,
          decoration: BoxDecoration(
            color: const Color(0xFFC9C6B9),
            borderRadius: BorderRadius.circular(3),
          ),
        ),
      ),
    );

    return isSecondary
        ? Transform.rotate(angle: -0.12, child: road)
        : road;
  }
}

class _StreetLabel extends StatelessWidget {
  const _StreetLabel({
    required this.text,
    required this.color,
  });

  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: Theme.of(context).textTheme.labelSmall?.copyWith(
            color: color,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.8,
          ),
    );
  }
}

class _MapBadge extends StatelessWidget {
  const _MapBadge({
    required this.icon,
    required this.label,
  });

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.small,
        vertical: AppSpacing.xSmall,
      ),
      decoration: BoxDecoration(
        color: colors.surface.withValues(alpha: 0.94),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: colors.primary),
          const SizedBox(width: AppSpacing.xSmall),
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: colors.primary,
                  fontWeight: FontWeight.w700,
                ),
          ),
        ],
      ),
    );
  }
}

class _LocationPin extends StatelessWidget {
  const _LocationPin({
    required this.location,
    required this.isSelected,
    required this.onTap,
  });

  final SignalLocation location;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return IconButton(
      onPressed: onTap,
      tooltip: location.junctionName,
      icon: const Icon(Icons.location_on_rounded),
      style: IconButton.styleFrom(
        backgroundColor: isSelected ? colors.error : colors.primary,
        foregroundColor: Colors.white,
        shape: const CircleBorder(),
        minimumSize: const Size(48, 48),
      ),
    );
  }
}

class _SelectedLocationCard extends StatelessWidget {
  const _SelectedLocationCard({required this.location});

  final SignalLocation location;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.standard),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: colors.secondaryContainer,
                  child: Icon(
                    Icons.location_on_rounded,
                    color: colors.onSecondaryContainer,
                  ),
                ),
                const SizedBox(width: AppSpacing.medium),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Selected junction',
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xSmall),
                      Text(
                        location.junctionName,
                        style: theme.textTheme.titleMedium,
                      ),
                      Text(
                        location.address,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.standard),
            const Divider(height: 1),
            const SizedBox(height: AppSpacing.standard),
            Row(
              children: [
                Expanded(
                  child: _CoordinateValue(
                    label: 'LATITUDE',
                    value: location.latitude.toStringAsFixed(5),
                  ),
                ),
                const SizedBox(width: AppSpacing.standard),
                Expanded(
                  child: _CoordinateValue(
                    label: 'LONGITUDE',
                    value: location.longitude.toStringAsFixed(5),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.small),
            Text(
              'Sample location data · Not a live GPS reading',
              style: theme.textTheme.bodySmall?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CoordinateValue extends StatelessWidget {
  const _CoordinateValue({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: theme.textTheme.labelSmall?.copyWith(
            color: colors.onSurfaceVariant,
            letterSpacing: 0.8,
          ),
        ),
        const SizedBox(height: AppSpacing.xSmall),
        Text(value, style: theme.textTheme.titleSmall),
      ],
    );
  }
}
