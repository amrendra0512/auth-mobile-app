import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // ---------------- PRIMARY BRAND COLORS ----------------
  static const Color primaryBlueDark = Color(0xFF1D4ED8); // Gradient start
  static const Color primaryBlue = Color(0xFF2563EB); // Gradient end, links
  static const Color primaryAccent = Color(0xFF0D47A1); // Strong accent

  // ---------------- BACKGROUND COLORS ----------------
  static const Color background = Colors.white; // Main app bg
  static const Color backgroundLightGrey = Color(0xFFF9FAFB);
  static const Color backgroundGrey = Color(0xFFF3F4F6);
  static const Color inputBackground = Color(0xFFF5F7FA); // Form fields
  static const Color cardBackground = Colors.white;

  // ---------------- DARK MODE COLORS ----------------
  static const Color darkBackground = Color(0xFF0F0F0F);
  static const Color darkSurface = Color(0xFF1A1A1A);
  static const Color darkInputBackground = Color(0xFF222222);

  // ---------------- TEXT COLORS ----------------
  static const Color textPrimary = Color(0xFF111827); // Main black text
  static const Color textSecondary = Color(0xFF6B7280); // Subtitle text
  static const Color textHint = Color(0xFFA0A7B1); // Placeholder
  static const Color textLink = Color(0xFF2563EB); // Blue link

  // ---------------- SUCCESS / WARNING / ERROR ----------------
  static const Color success = Color(0xFF16A34A); // Green
  static const Color warning = Color(0xFFF59E0B); // Yellow/Amber
  static const Color error = Color(0xFFDC2626); // Red

  // ---------------- BORDER & DIVIDER COLORS ----------------
  static const Color borderGrey = Color(0xFFE5E7EB);
  static const Color dividerGrey = Color(0xFFE5E7EB);
  static const Color outlineGrey = Color(0xFFE5E7EB);

  // ---------------- SHIMMER ----------------
  static const Color shimmerBase = Color(0xFFE0E0E0);
  static const Color shimmerHighlight = Color(0xFFF5F5F5);

  // ---------------- BUTTONS ----------------
  static const Color googleBorder = Color(0xFFE5E7EB);
  static const Color buttonShadow = Color(0x332563EB); // 20% opacity primary

  // ---------------- ICON COLORS ----------------
  static const Color iconPrimary = Color(0xFF2563EB);
  static const Color iconGrey = Color(0xFF9CA3AF);

  // ---------------- OVERLAY ----------------
  static const Color blackOpacity50 = Color(0x80000000); // 50% overlay

  // ---------------- OTHER ----------------
  static const Color white = Colors.white;
  static const Color black = Colors.black;
  static const Color transparent = Colors.transparent;

  static const Color signupBlueStart = Color(0xFFA3BFFF);
  static const Color signupBlueEnd = Color(0xFF5D85F7);
}
