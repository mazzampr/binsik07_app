import 'package:flutter/material.dart';

/// Binsik-Digital Color System
/// Based on PRD specifications
class AppColors {
  AppColors._(); // Private constructor to prevent instantiation

  // ==================== Primary Colors ====================
  static const Color primary = Color(
    0xFF1B3A6B,
  ); // #1B3A6B - Header, CTA, Heading
  static const Color secondary = Color(
    0xFF2E75B6,
  ); // #2E75B6 - Sub-heading, Links, Icons

  // ==================== Status Colors ====================
  static const Color success = Color(
    0xFF1A7A4A,
  ); // #1A7A4A - Safe score, Approved, Hadir
  static const Color danger = Color(
    0xFFC0392B,
  ); // #C0392B - Below threshold, Rejected, Alfa
  static const Color warning = Color(
    0xFFC55A11,
  ); // #C55A11 - Near threshold, Izin

  // ==================== Surface Colors ====================
  static const Color surface = Color(
    0xFFF2F7FB,
  ); // #F2F7FB - Card background, table alt row
  static const Color background = Color(0xFFFFFFFF);
  static const Color surfaceDark = Color(0xFFE8EDF3);

  // ==================== Semantic Colors (Score-based) ====================
  /// Get color based on score and threshold
  ///
  /// score >= threshold + 10: Success (green)
  /// score >= threshold: Light green
  /// score >= threshold - 5: Warning (orange)
  /// score < threshold - 5: Danger (red)
  static Color getScoreColor(int score, {required int threshold}) {
    if (score >= threshold + 10) return success; // Well above threshold
    if (score >= threshold) return Colors.green[300]!; // Just above threshold
    if (score >= threshold - 5) return warning; // Close to threshold
    return danger; // Below threshold
  }

  // ==================== Attendance Colors ====================
  static const Color hadirColor = success;
  static const Color izinColor = warning;
  static const Color alfaColor = danger;

  // ==================== Text Colors ====================
  static const Color textPrimary = Color(0xFF1A1A1A);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color textHint = Color(0xFF9CA3AF);
  static const Color textOnPrimary = Colors.white;

  // ==================== Border Colors ====================
  static const Color borderLight = Color(0xFFE5E7EB);
  static const Color borderMedium = Color(0xFFD1D5DB);
}
