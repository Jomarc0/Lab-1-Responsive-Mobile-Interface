import 'package:flutter/material.dart';

// ─── Brand colors ────────────────────────────────────────────────────────────
class AppColors {
  AppColors._();

  static const Color maroon = Color(0xFF7B181E);
  static const Color maroonDark = Color(0xFF601217);
  static const Color green = Color(0xFF234B20);
  static const Color greenDark = Color(0xFF1A3818);
  static const Color yellow = Color(0xFFFACC15);
  static const Color background = Color(0xFFF1F5F9);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color soft = Color(0xFFF8FAFC);
  static const Color border = Color(0xFFE2E8F0);
  static const Color text = Color(0xFF0F172A);
  static const Color muted = Color(0xFF64748B);
  static const Color faint = Color(0xFF94A3B8);
  static const Color success = Color(0xFF16A34A);
  static const Color warning = Color(0xFFD97706);
}

// ─── Shared box shadow ───────────────────────────────────────────────────────
List<BoxShadow> get appShadow => [
      BoxShadow(
        color: const Color(0xFF0F172A).withOpacity(0.12),
        blurRadius: 18,
        offset: const Offset(0, 10),
      ),
    ];