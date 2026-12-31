import 'package:material_ui/material_ui.dart';

class AppTheme {
  AppTheme._();

  static const Color primaryBlue = Color(0xFF0D47A1);
  static const Color secondaryBlue = Color(0xFF1976D2);
  static const Color accentRed = Color(0xFFD32F2F);
  static const Color pureWhite = Color(0xFFFFFFFF);
  static const Color softSurface = Color(0xFFF5F7FB);

  static ThemeData get lightTheme {
    const colorScheme = ColorScheme(
      brightness: Brightness.light,
      primary: primaryBlue,
      onPrimary: pureWhite,
      primaryContainer: Color(0xFFE3EDFF),
      onPrimaryContainer: Color(0xFF002171),
      secondary: accentRed,
      onSecondary: pureWhite,
      secondaryContainer: Color(0xFFFFEBEE),
      onSecondaryContainer: Color(0xFF8E0000),
      error: accentRed,
      onError: pureWhite,
      surface: pureWhite,
      onSurface: Color(0xFF1A1F36),
      surfaceContainerHighest: softSurface,
      onSurfaceVariant: Color(0xFF4A5568),
      outline: Color(0xFFD0D9E8),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: softSurface,
      appBarTheme: const AppBarTheme(
        backgroundColor: primaryBlue,
        foregroundColor: pureWhite,
        centerTitle: true,
        elevation: 0,
      ),
      cardTheme: CardThemeData(
        color: pureWhite,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: Color(0xFFDCE4F2)),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: accentRed,
          foregroundColor: pureWhite,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }

  static ThemeData get darkTheme {
    const colorScheme = ColorScheme(
      brightness: Brightness.dark,
      primary: Color(0xFF64B5F6),
      onPrimary: Color(0xFF001B3D),
      primaryContainer: Color(0xFF0D47A1),
      onPrimaryContainer: pureWhite,
      secondary: Color(0xFFEF5350),
      onSecondary: Color(0xFF3E0000),
      secondaryContainer: Color(0xFF9A0007),
      onSecondaryContainer: pureWhite,
      error: Color(0xFFEF5350),
      onError: Color(0xFF3E0000),
      surface: Color(0xFF0F172A),
      onSurface: pureWhite,
      surfaceContainerHighest: Color(0xFF1E293B),
      onSurfaceVariant: Color(0xFFCBD5E1),
      outline: Color(0xFF334155),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: const Color(0xFF0B1220),
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFF0D47A1),
        foregroundColor: pureWhite,
        centerTitle: true,
        elevation: 0,
      ),
      cardTheme: CardThemeData(
        color: const Color(0xFF162033),
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: Color(0xFF26354D)),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: accentRed,
          foregroundColor: pureWhite,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}
