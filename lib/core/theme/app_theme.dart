import 'package:flutter/material.dart';

class AppColors {
  static const Color background = Color(0xFFFBF1E6);
  static const Color cardBackground = Colors.white;
  static const Color textMain = Colors.black;
  static const Color textSecondary = Color(0xFF909090);
  static const Color textTertiary = Color(0xFFBDBDBD);
  static const Color statusEnCurso = Color(0xFFD4AC88);
  static const Color statusProximo = Color(0xFFAFAFAF);
  static const Color inputBackground = Color(0xFFE8E2D8);
  static const Color buttonPrimaryBackground = Color(0xFF333333);
  // ... asegúrate de tener estas líneas:
  static const Color bottomBarIndicatorSelected = Colors.black;
  static const Color bottomBarIndicatorUnselected = Color(0xFFAFAFAF);
  
  // Incluye también el resto de los colores necesarios para evitar otros errores
  static const Color cardGradientStart = Color(0xFFFAF3E9);
  static const Color cardGradientEnd = Color(0xFFB0AAA0);
  static const Color statusChipBackground = Color(0xFFD4AC88);
  // ...
}


class AppTheme {
  static ThemeData get lightTheme { 
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.background,
      textTheme: const TextTheme(
        displayLarge: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: AppColors.textMain),
        titleLarge: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.textMain),
        titleMedium: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textMain),
        bodyLarge: TextStyle(fontSize: 16, color: AppColors.textMain),
        bodyMedium: TextStyle(fontSize: 14, color: AppColors.textSecondary),
      ),
      cardTheme: CardThemeData(
        color: AppColors.cardBackground,
        elevation: 2,
        shadowColor: Colors.black.withValues(alpha: 0.1),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.inputBackground,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
      ),
    );
  }
}