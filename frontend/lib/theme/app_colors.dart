import 'package:flutter/material.dart';

/// Checkiva's professional Indian-inspired color palette.
/// Rooted in Peacock Teal (Mayur), Royal Indigo (Neel), Saffron Gold (Kesari),
/// and Warm Ivory (Sandstone) with accessible contrast in light and dark modes.
class AppColors {
  AppColors._();

  // Brand Primary — Peacock Teal (Mayur)
  static const Color peacockTeal = Color(0xFF0F766E);
  static const Color peacockTealLight = Color(0xFF14B8A6);
  static const Color peacockTealDark = Color(0xFF115E59);

  // Brand Secondary — Saffron Gold (Kesari)
  static const Color saffronGold = Color(0xFFD97706);
  static const Color saffronGoldLight = Color(0xFFF59E0B);
  static const Color saffronGoldSoft = Color(0xFFFEF3C7);

  // Brand Deep — Royal Indigo (Neel)
  static const Color royalIndigo = Color(0xFF1E1B4B);
  static const Color royalIndigoSoft = Color(0xFF312E81);

  // Neutral Surfaces — Light (Warm Ivory / Sandstone)
  static const Color ivoryBackground = Color(0xFFFFFBF5);
  static const Color sandstoneSurface = Color(0xFFF5EFE6);
  static const Color lightBorder = Color(0xFFE5DAC8);
  static const Color slateInk = Color(0xFF1F2937);
  static const Color mutedInk = Color(0xFF6B7280);

  // Neutral Surfaces — Dark (Deep Night Indigo)
  static const Color nightBackground = Color(0xFF0F111A);
  static const Color nightSurface = Color(0xFF1A1D2B);
  static const Color nightCard = Color(0xFF23273A);
  static const Color nightBorder = Color(0xFF323752);
  static const Color ivoryInk = Color(0xFFF9F6F0);

  // Semantic Colors
  static const Color tulsiSuccess = Color(0xFF15803D);
  static const Color kumkumError = Color(0xFFB91C1C);
  static const Color haldiWarning = Color(0xFFB45309);
  static const Color lotusInfo = Color(0xFF0369A1);
}
