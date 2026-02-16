import 'package:flutter/material.dart';

/// Centralized color definitions for the entire app.
/// When integrating a backend with dynamic themes, update values here.
class AppColors {
  AppColors._(); // Private constructor to prevent instantiation

  // ── Primary Brand ──────────────────────────────────────────
  static const Color primary = Color(0xFF228BE6);
  static const Color primaryLight = Color(0xFFE7F5FF);
  static const Color primaryDark = Color(0xFF1C7ED6);

  // ── Background & Surface ───────────────────────────────────
  static const Color background = Color(0xFFF8F9FA);
  static const Color surface = Colors.white;
  static const Color cardBorder = Color(0xFFE9ECEF);

  // ── Text ───────────────────────────────────────────────────
  static const Color textPrimary = Color(0xFF031023);
  static const Color textSecondary = Color(0xFF495057);
  static const Color textMuted = Color(0xFF6C757D);
  static const Color textLight = Color(0xFFADB5BD);

  // ── Emergency / Danger ─────────────────────────────────────
  static const Color danger = Color(0xFFC92A2A);
  static const Color dangerLight = Color(0xFFFFF5F5);
  static const Color dangerAccent = Color(0xFFE03131);

  // ── Success / Green ────────────────────────────────────────
  static const Color success = Color(0xFF087F5B);
  static const Color successLight = Color(0xFFE6FCF5);
  static const Color successAccent = Color(0xFF0ca678);

  // ── Warning / Orange ───────────────────────────────────────
  static const Color warning = Color(0xFFF59F00);
  static const Color warningLight = Color(0xFFFFF9DB);
  static const Color warningDark = Color(0xFFE67700);
  static const Color warningBorder = Color(0xFFFFD43B);
  static const Color orange = Color(0xFFFD7E14);
  static const Color orangeLight = Color(0xFFFFF4E6);
  static const Color orangeDark = Color(0xFFD9480F);

  // ── Purple ─────────────────────────────────────────────────
  static const Color purple = Color(0xFF7048E8);
  static const Color purpleLight = Color(0xFFF3F0FF);
  static const Color purpleDark = Color(0xFF5F3DC4);
  static const Color purpleBorder = Color(0xFFE5DBFF);

  // ── Blue ───────────────────────────────────────────────────
  static const Color blue = Color(0xFF1C7ED6);
  static const Color blueLight = Color(0xFFE7F5FF);

  // ── Dividers & borders ─────────────────────────────────────
  static const Color divider = Color(0xFFF1F3F5);
  static const Color border = Color(0xFFDEE2E6);
}
