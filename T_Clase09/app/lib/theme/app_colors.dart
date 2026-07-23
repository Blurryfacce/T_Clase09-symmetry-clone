import 'package:flutter/material.dart';

/// Paleta extraída del análisis de marca de Symmetry (ver
/// T_Clase09/Documentacion/01_Analisis_Mercado_Color.md).
class AppColors {
  AppColors._();

  static const Color background = Color(0xFF121212);
  static const Color surface = Color(0xFF1C1C1E);
  static const Color surfaceVariant = Color(0xFF262628);
  static const Color divider = Color(0xFF2E2E30);

  static const Color primary = Color(0xFFFF5A36);
  static const Color primaryVariant = Color(0xFFFF7A5C);
  static const Color secondary = Color(0xFF2FD675);

  static const Color textPrimary = Color(0xFFF5F5F5);
  static const Color textSecondary = Color(0xFFA0A0A3);
  static const Color textDisabled = Color(0xFF5C5C5E);

  static const Color rankBronze = Color(0xFFCD7F32);
  static const Color rankSilver = Color(0xFFC0C0C8);
  static const Color rankGold = Color(0xFFFFC94A);
  static const Color rankPlatinum = Color(0xFF7FE3E8);
  static const Color rankDiamond = Color(0xFFB985FF);

  static const List<Color> difficultyColors = [
    Color(0xFF2FD675),
    Color(0xFFFFC94A),
    Color(0xFFFF5A36),
  ];
}
