import 'package:flutter/material.dart';

class AppColors {
  // Background Colors (Deep Slate & Midnight Navy)
  static const Color background = Color(0xFF0B0F19);
  static const Color surface = Color(0xFF131C2E);
  static const Color surfaceCard = Color(0xFF1E293B);
  static const Color surfaceLight = Color(0xFF334155);

  // Cyber Neon Accents
  static const Color primaryNeon = Color(0xFF38BDF8); // Electric Sky Cyan
  static const Color primaryCyan = Color(0xFF00F0FF); // Cyber Glow Cyan
  static const Color accentMint = Color(0xFF10B981);  // Cyber Emerald / Favorable
  static const Color accentAmber = Color(0xFFF59E0B); // Electric Sun / Warning
  static const Color accentCoral = Color(0xFFFB7185); // High Temp / Alert
  static const Color accentPurple = Color(0xFFA855F7); // Night / Atmospheric

  // Text Colors
  static const Color textPrimary = Color(0xFFF8FAFC);   // Crisp White
  static const Color textSecondary = Color(0xFF94A3B8); // Muted Slate
  static const Color textTertiary = Color(0xFF64748B);  // Subtle Gray
  static const Color textAccent = Color(0xFF38BDF8);    // Cyan Highlight

  // Border & Glow
  static const Color borderSubtle = Color(0x3338BDF8);  // 20% opacity cyan
  static const Color dividerColor = Color(0xFF1E293B);

  // Gradient Gradients
  static const LinearGradient cardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF1E293B),
      Color(0xFF0F172A),
    ],
  );

  static const LinearGradient heroWeatherGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFF1E3A8A), // Deep Royal Slate
      Color(0xFF0F172A), // Midnight Dark
    ],
  );

  static const LinearGradient neonAccentGradient = LinearGradient(
    colors: [
      Color(0xFF00F0FF),
      Color(0xFF38BDF8),
    ],
  );
}
