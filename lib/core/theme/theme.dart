import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Centralized app theme for EduFlash.
///
/// - Uses two Google fonts: Poppins (headings) and Inter (body).
/// - Exposes `AppTheme.themeData` which can be passed to `MaterialApp.theme`.
class AppTheme {
  AppTheme._();

  // Primary brand colors (seed used to derive a ColorScheme)
  static const Color _brandPrimary = Color(0xFF0066CC); // deep blue
  static const Color _brandSecondary = Color(0xFFFFC857); // warm yellow

  static final ColorScheme _lightColorScheme = ColorScheme.fromSeed(
    seedColor: _brandPrimary,
    primary: _brandPrimary,
    secondary: _brandSecondary,
    brightness: Brightness.light,
  );

  static final ColorScheme _darkColorScheme = ColorScheme.fromSeed(
    seedColor: _brandPrimary,
    primary: _brandPrimary,
    secondary: _brandSecondary,
    brightness: Brightness.dark,
  );

  /// Public theme data (light). Use [useDark] if you prefer dark mode.
  static ThemeData themeData({bool useDark = false}) {
    final colorScheme = useDark ? _darkColorScheme : _lightColorScheme;

    return ThemeData(
      colorScheme: colorScheme,
      primaryColor: colorScheme.primary,
      scaffoldBackgroundColor: colorScheme.background,
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
        elevation: 2,
        titleTextStyle: _headingTextStyle().copyWith(fontSize: 20),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: colorScheme.secondary,
        foregroundColor: colorScheme.onSecondary,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
          textStyle: _buttonTextStyle(),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
      ),
      // Compose a TextTheme that mixes two Google fonts: Poppins for headings,
      // Inter for body text.
      textTheme: _textTheme(colorScheme),
      useMaterial3: true,
    );
  }

  // Headings use Poppins (friendly, slightly geometric)
  static TextStyle _headingTextStyle({Color? color}) => GoogleFonts.poppins(
        color: color,
        fontWeight: FontWeight.w600,
      );

  // Body uses Inter (clean, highly readable at small sizes)
  static TextStyle _bodyTextStyle({Color? color}) => GoogleFonts.inter(
        color: color,
        fontWeight: FontWeight.w400,
      );

  static TextStyle _buttonTextStyle() => GoogleFonts.inter(
        fontWeight: FontWeight.w600,
        fontSize: 14,
      );

  static TextTheme _textTheme(ColorScheme colorScheme) {
    final onBackground = colorScheme.onBackground;

    return TextTheme(
      displayLarge: _headingTextStyle(color: onBackground).copyWith(fontSize: 57, height: 1.12),
      displayMedium: _headingTextStyle(color: onBackground).copyWith(fontSize: 45, height: 1.16),
      displaySmall: _headingTextStyle(color: onBackground).copyWith(fontSize: 36, height: 1.2),

      headlineLarge: _headingTextStyle(color: onBackground).copyWith(fontSize: 32, height: 1.25),
      headlineMedium: _headingTextStyle(color: onBackground).copyWith(fontSize: 28, height: 1.3),
      headlineSmall: _headingTextStyle(color: onBackground).copyWith(fontSize: 24, height: 1.3),

      titleLarge: _headingTextStyle(color: onBackground).copyWith(fontSize: 20, height: 1.3),
      titleMedium: _headingTextStyle(color: onBackground).copyWith(fontSize: 16, height: 1.4),
      titleSmall: _headingTextStyle(color: onBackground).copyWith(fontSize: 14, height: 1.4),

      bodyLarge: _bodyTextStyle(color: onBackground).copyWith(fontSize: 16, height: 1.5),
      bodyMedium: _bodyTextStyle(color: onBackground).copyWith(fontSize: 14, height: 1.45),
      bodySmall: _bodyTextStyle(color: onBackground).copyWith(fontSize: 12, height: 1.33),

      labelLarge: _bodyTextStyle(color: onBackground).copyWith(fontSize: 14, fontWeight: FontWeight.w600),
      labelSmall: _bodyTextStyle(color: onBackground).copyWith(fontSize: 11, fontWeight: FontWeight.w600),
    );
  }
}
