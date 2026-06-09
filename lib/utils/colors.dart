import 'dart:ui';

class AppColors {
  static final AppColors _singleton = AppColors._internal();

  factory AppColors() {
    return _singleton;
  }

  AppColors._internal();
  static Color background = Color(0xFF0F172A);
  static Color panelColor  = Color(0xFF111827);
  static Color textColor  = Color(0xFFE5E7EB);
}