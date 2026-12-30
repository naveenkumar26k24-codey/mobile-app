import 'package:flutter/material.dart';

import '../themes/app_spacing.dart';

/// Material 3 window size classes tailored for Android phones, foldables,
/// and tablets.
enum ScreenSizeClass {
  /// Phones in portrait (< 600 dp).
  compact,

  /// Foldables and small tablets (600 - 839 dp).
  medium,

  /// Large tablets and landscape layouts (>= 840 dp).
  expanded,
}

abstract final class Responsive {
  static const double compactMaxWidth = 600;
  static const double mediumMaxWidth = 840;

  static ScreenSizeClass sizeClassForWidth(double width) {
    if (width < compactMaxWidth) return ScreenSizeClass.compact;
    if (width < mediumMaxWidth) return ScreenSizeClass.medium;
    return ScreenSizeClass.expanded;
  }

  static ScreenSizeClass of(BuildContext context) {
    return sizeClassForWidth(MediaQuery.sizeOf(context).width);
  }

  static EdgeInsets pagePadding(double width) {
    return switch (sizeClassForWidth(width)) {
      ScreenSizeClass.compact =>
        const EdgeInsets.symmetric(
          horizontal: AppSpacing.standard,
          vertical: AppSpacing.mediumLarge,
        ),
      ScreenSizeClass.medium =>
        const EdgeInsets.symmetric(
          horizontal: AppSpacing.large,
          vertical: AppSpacing.large,
        ),
      ScreenSizeClass.expanded =>
        const EdgeInsets.symmetric(
          horizontal: AppSpacing.xLarge,
          vertical: AppSpacing.large,
        ),
    };
  }

  static int gridColumns(double width) {
    return switch (sizeClassForWidth(width)) {
      ScreenSizeClass.compact => 1,
      ScreenSizeClass.medium => 2,
      ScreenSizeClass.expanded => 2,
    };
  }
}
