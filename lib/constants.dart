import 'package:flutter/material.dart';

class AppColors {
  static const Color orange = Color(0xFFE8671A);
  static const Color dark   = Color(0xFF111820);
  static const Color mid    = Color(0xFF1E2A35);
  static const Color light  = Color(0xFFF4F1EC);
  static const Color muted  = Color(0xFF8A96A0);
  static const Color white  = Colors.white;
}

class AppTextStyles {
  static const TextStyle tag = TextStyle(
    fontSize: 11, letterSpacing: 3,
    color: AppColors.orange, fontWeight: FontWeight.w500,
  );
  static const TextStyle h2 = TextStyle(
    fontSize: 36, fontWeight: FontWeight.w700,
    color: AppColors.light, height: 1.1,
  );
  static const TextStyle body = TextStyle(
    fontSize: 15, color: AppColors.muted,
    height: 1.8, fontWeight: FontWeight.w300,
  );
  static const TextStyle statNum = TextStyle(
    fontSize: 36, fontWeight: FontWeight.w700, color: AppColors.white,
  );
  static const TextStyle statLabel = TextStyle(
    fontSize: 10, letterSpacing: 1.5,
    color: Color(0xBFFFFFFF), fontWeight: FontWeight.w400,
  );
}