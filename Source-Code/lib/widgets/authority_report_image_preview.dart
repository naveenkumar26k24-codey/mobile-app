import 'package:flutter/material.dart';

import '../models/authority_report.dart';
import '../themes/app_spacing.dart';

class AuthorityReportImagePreview extends StatelessWidget {
  const AuthorityReportImagePreview({
    super.key,
    required this.report,
    required this.width,
    required this.height,
    this.onTap,
  });

  final AuthorityReport report;
  final double width;
  final double height;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Semantics(
      image: true,
      label: report.photoCaption,
      child: SizedBox(
        width: width,
        height: height,
        child: Material(
          color: colors.primaryContainer,
          borderRadius: BorderRadius.circular(14),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: Stack(
              fit: StackFit.expand,
              children: [
                DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        colors.primaryContainer,
                        colors.secondaryContainer,
                      ],
                    ),
                  ),
                ),
                Positioned(
                  left: -12,
                  right: -12,
                  bottom: 0,
                  height: height * 0.3,
                  child: ColoredBox(
                    color: colors.onSurface.withValues(alpha: 0.58),
                  ),
                ),
                Center(
                  child: Icon(
                    _faultIcon(report.faultType),
                    size: height * 0.48,
                    color: colors.onPrimaryContainer,
                  ),
                ),
                Positioned(
                  left: AppSpacing.xSmall,
                  right: AppSpacing.xSmall,
                  bottom: AppSpacing.xSmall,
                  child: Text(
                    height <= 64 ? 'SAMPLE' : 'SAMPLE IMAGE',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.3,
                        ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

IconData _faultIcon(String faultType) {
  return switch (faultType) {
    'Light is out' => Icons.lightbulb_outline_rounded,
    'Damaged signal' => Icons.construction_rounded,
    'Incorrect timing' => Icons.timer_outlined,
    _ => Icons.traffic_rounded,
  };
}
