import 'package:flutter/material.dart';

import '../themes/app_colors.dart';

class SignalSyncLogo extends StatelessWidget {
  const SignalSyncLogo({
    super.key,
    this.size = 96,
  });

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.teal, AppColors.navy],
        ),
        borderRadius: BorderRadius.circular(size * 0.28),
        boxShadow: [
          BoxShadow(
            color: AppColors.navy.withValues(alpha: 0.24),
            blurRadius: size * 0.28,
            offset: Offset(0, size * 0.1),
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Icon(
            Icons.health_and_safety_rounded,
            color: Colors.white,
            size: size * 0.62,
          ),
          Positioned(
            right: size * 0.11,
            bottom: size * 0.11,
            child: Container(
              width: size * 0.32,
              height: size * 0.32,
              decoration: BoxDecoration(
                color: AppColors.amber,
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.white,
                  width: size * 0.025,
                ),
              ),
              child: Icon(
                Icons.sync_rounded,
                size: size * 0.19,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
