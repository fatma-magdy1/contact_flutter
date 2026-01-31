import 'package:flutter/material.dart';

class AppColor {
  static const dartBlue = Color(0xFF29384D);
  static const lightBlue = Color(0xFFE2F4F6);
  static const gold = Color(0xFFFFF1D4);
  static const red = Color(0xFFEE403D);
  static const white = Colors.white;
}

class AppTextStyle {
  static const titleLarge = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
    color: AppColor.gold,
  );

  static const titleMedium = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: AppColor.gold,
  );

  static const bodySmall = TextStyle(fontSize: 10, color: AppColor.gold);

  static TextStyle? get button => null;
}
