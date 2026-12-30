import 'package:flutter/material.dart';

import '../themes/app_spacing.dart';

class CameraCaptureScreen extends StatefulWidget {
  const CameraCaptureScreen({super.key});

  @override
  State<CameraCaptureScreen> createState() => _CameraCaptureScreenState();
}

class _CameraCaptureScreenState extends State<CameraCaptureScreen> {
  bool _hasCaptured = false;

  void _capture() {
    setState(() => _hasCaptured = true);
  }

  void _retake() {
    setState(() => _hasCaptured = false);
  }

  void _confirm() {
    Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    const cameraSurface = Color(0xFF101B27);
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: cameraSurface,
      appBar: AppBar(
        backgroundColor: cameraSurface,
        foregroundColor: Colors.white,
        title: const Text('Capture signal photo'),
        leading: IconButton(
          tooltip: 'Cancel capture',
          onPressed: () => Navigator.of(context).pop(false),
          icon: const Icon(Icons.close_rounded),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.standard,
            AppSpacing.small,
            AppSpacing.standard,
            AppSpacing.large,
          ),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.medium,
                  vertical: AppSpacing.small,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.10),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.info_outline_rounded,
                      size: 18,
                      color: Colors.white.withValues(alpha: 0.85),
                    ),
                    const SizedBox(width: AppSpacing.small),
                    Text(
                      'Simulated camera · No camera access',
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.standard),
              Expanded(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 260),
                  switchInCurve: Curves.easeOutCubic,
                  switchOutCurve: Curves.easeInCubic,
                  child: _SignalViewfinder(
                    key: ValueKey(_hasCaptured),
                    isCaptured: _hasCaptured,
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.large),
              if (_hasCaptured) ...[
                Text(
                  'Preview your demo capture',
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: AppSpacing.standard),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: _retake,
                        icon: const Icon(Icons.refresh_rounded),
                        label: const Text('Retake'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.white,
                          side: BorderSide(
                            color: Colors.white.withValues(alpha: 0.6),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.standard),
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: _confirm,
                        icon: const Icon(Icons.check_rounded),
                        label: const Text('Confirm'),
                      ),
                    ),
                  ],
                ),
              ] else ...[
                Text(
                  'Point the frame at the signal you want to report.',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: Colors.white.withValues(alpha: 0.82),
                  ),
                ),
                const SizedBox(height: AppSpacing.standard),
                _CaptureButton(onPressed: _capture),
                const SizedBox(height: AppSpacing.small),
                Text(
                  'Capture',
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: Colors.white,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _SignalViewfinder extends StatelessWidget {
  const _SignalViewfinder({
    super.key,
    required this.isCaptured,
  });

  final bool isCaptured;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(28),
      child: Stack(
        fit: StackFit.expand,
        children: [
          const _DemoSignalScene(),
          if (isCaptured)
            ColoredBox(
              color: Colors.black.withValues(alpha: 0.18),
              child: Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.medium,
                    vertical: AppSpacing.small,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.58),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.check_circle_rounded, color: Colors.white),
                      SizedBox(width: AppSpacing.small),
                      Text(
                        'DEMO PHOTO PREVIEW',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.8,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            )
          else
            const _FrameGuides(),
          Positioned(
            top: AppSpacing.standard,
            left: AppSpacing.standard,
            child: _CameraTag(
              icon: isCaptured
                  ? Icons.photo_outlined
                  : Icons.center_focus_strong_rounded,
              label: isCaptured ? 'PREVIEW' : 'VIEWFINDER',
            ),
          ),
          if (!isCaptured)
            const Positioned(
              top: AppSpacing.standard,
              right: AppSpacing.standard,
              child: _CameraTag(
                icon: Icons.circle,
                label: 'DEMO',
                isRecording: true,
              ),
            ),
        ],
      ),
    );
  }
}

class _DemoSignalScene extends StatelessWidget {
  const _DemoSignalScene();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Stack(
          fit: StackFit.expand,
          children: [
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xFF77AEC0),
                    Color(0xFFDBD5B8),
                    Color(0xFF637E68),
                  ],
                  stops: [0, 0.68, 0.69],
                ),
              ),
            ),
            Positioned(
              left: -20,
              right: -20,
              bottom: 0,
              height: constraints.maxHeight * 0.34,
              child: const _DemoRoad(),
            ),
            Positioned(
              left: constraints.maxWidth * 0.17,
              bottom: constraints.maxHeight * 0.31,
              child: _Building(
                width: constraints.maxWidth * 0.23,
                height: constraints.maxHeight * 0.31,
                color: const Color(0xFFB88C68),
              ),
            ),
            Positioned(
              right: constraints.maxWidth * 0.13,
              bottom: constraints.maxHeight * 0.31,
              child: _Building(
                width: constraints.maxWidth * 0.25,
                height: constraints.maxHeight * 0.40,
                color: const Color(0xFF9A7965),
              ),
            ),
            Positioned(
              left: constraints.maxWidth * 0.53,
              bottom: constraints.maxHeight * 0.28,
              child: const _TrafficLight(),
            ),
          ],
        );
      },
    );
  }
}

class _Building extends StatelessWidget {
  const _Building({
    required this.width,
    required this.height,
    required this.color,
  });

  final double width;
  final double height;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: color,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(10)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Wrap(
          spacing: 10,
          runSpacing: 12,
          children: List.generate(
            6,
            (index) => Container(
              width: 14,
              height: 20,
              decoration: BoxDecoration(
                color: const Color(0xFFFFE6B7).withValues(alpha: 0.78),
                borderRadius: BorderRadius.circular(3),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _DemoRoad extends StatelessWidget {
  const _DemoRoad();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final lineHeight = (constraints.maxHeight - 36)
            .clamp(0.0, constraints.maxHeight)
            .toDouble();

        return DecoratedBox(
          decoration: const BoxDecoration(
            color: Color(0xFF384A50),
            borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
          ),
          child: Center(
            child: Container(
              width: 5,
              height: lineHeight,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.75),
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _TrafficLight extends StatelessWidget {
  const _TrafficLight();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 14,
          height: 110,
          decoration: BoxDecoration(
            color: const Color(0xFF27343A),
            borderRadius: BorderRadius.circular(7),
          ),
        ),
        Container(
          width: 56,
          padding: const EdgeInsets.all(7),
          decoration: BoxDecoration(
            color: const Color(0xFF1F2A2F),
            borderRadius: BorderRadius.circular(17),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.32),
              width: 2,
            ),
            boxShadow: const [
              BoxShadow(
                color: Colors.black38,
                blurRadius: 16,
                offset: Offset(0, 8),
              ),
            ],
          ),
          child: const Column(
            children: [
              _SignalLamp(color: Color(0xFFE95252), isLit: true),
              SizedBox(height: 7),
              _SignalLamp(color: Color(0xFFF2B544)),
              SizedBox(height: 7),
              _SignalLamp(color: Color(0xFF43AD79)),
            ],
          ),
        ),
      ],
    );
  }
}

class _SignalLamp extends StatelessWidget {
  const _SignalLamp({
    required this.color,
    this.isLit = false,
  });

  final Color color;
  final bool isLit;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 28,
      height: 28,
      decoration: BoxDecoration(
        color: isLit ? color : color.withValues(alpha: 0.24),
        shape: BoxShape.circle,
        boxShadow: isLit
            ? [BoxShadow(color: color.withValues(alpha: 0.7), blurRadius: 12)]
            : null,
      ),
    );
  }
}

class _FrameGuides extends StatelessWidget {
  const _FrameGuides();

  @override
  Widget build(BuildContext context) {
    const guideSize = 34.0;
    const color = Colors.white;

    return Stack(
      children: [
        Positioned(
          top: 72,
          bottom: 72,
          left: 28,
          right: 28,
          child: DecoratedBox(
            decoration: BoxDecoration(
              border: Border.all(color: color.withValues(alpha: 0.30)),
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
        for (final alignment in const [
          Alignment.topLeft,
          Alignment.topRight,
          Alignment.bottomLeft,
          Alignment.bottomRight,
        ])
          Align(
            alignment: alignment,
            child: Padding(
              padding: const EdgeInsets.all(22),
              child: SizedBox(
                width: guideSize,
                height: guideSize,
                child: CustomPaint(
                  painter: _CornerGuidePainter(color: color),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _CornerGuidePainter extends CustomPainter {
  const _CornerGuidePainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color.withValues(alpha: 0.92)
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    const cornerLength = 14.0;
    final path = Path()
      ..moveTo(0, cornerLength)
      ..lineTo(0, 0)
      ..lineTo(cornerLength, 0)
      ..moveTo(size.width - cornerLength, 0)
      ..lineTo(size.width, 0)
      ..lineTo(size.width, cornerLength)
      ..moveTo(0, size.height - cornerLength)
      ..lineTo(0, size.height)
      ..lineTo(cornerLength, size.height)
      ..moveTo(size.width - cornerLength, size.height)
      ..lineTo(size.width, size.height)
      ..lineTo(size.width, size.height - cornerLength);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _CornerGuidePainter oldDelegate) =>
      oldDelegate.color != color;
}

class _CameraTag extends StatelessWidget {
  const _CameraTag({
    required this.icon,
    required this.label,
    this.isRecording = false,
  });

  final IconData icon;
  final String label;
  final bool isRecording;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.small,
        vertical: AppSpacing.xSmall,
      ),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.58),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 14,
            color: isRecording ? const Color(0xFFFF6868) : Colors.white,
          ),
          const SizedBox(width: AppSpacing.xSmall),
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.6,
                ),
          ),
        ],
      ),
    );
  }
}

class _CaptureButton extends StatelessWidget {
  const _CaptureButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 76,
      height: 76,
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 3),
      ),
      child: IconButton(
        tooltip: 'Capture photo',
        onPressed: onPressed,
        icon: const Icon(Icons.camera_alt_rounded),
        style: IconButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: Theme.of(context).colorScheme.primary,
          shape: const CircleBorder(),
        ),
      ),
    );
  }
}
