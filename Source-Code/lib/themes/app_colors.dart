import 'package:flutter/material.dart';

abstract final class AppColors {
  static const navy = Color(0xFF163A59);
  static const teal = Color(0xFF087F8C);
  static const amber = Color(0xFF9A5700);
  static const success = Color(0xFF167447);
  static const successDark = Color(0xFF70D6A5);
  static const danger = Color(0xFFB3261E);

  static Color successFor(ThemeData theme) =>
      theme.brightness == Brightness.dark ? successDark : success;
}
