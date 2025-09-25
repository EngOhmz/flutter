import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// A utility class for handling theme-related functionality.
class ThemeUtils {
  // Private constructor to prevent instantiation
  ThemeUtils._();

  // Light theme colors
  static const Color _lightPrimaryColor = Color(0xFF6200EE);
  static const Color _lightPrimaryVariant = Color(0xFF3700B3);
  static const Color _lightSecondaryColor = Color(0xFF03DAC6);
  static const Color _lightSecondaryVariant = Color(0xFF018786);
  static const Color _lightBackgroundColor = Color(0xFFFFFFFF);
  static const Color _lightSurfaceColor = Color(0xFFFFFFFF);
  static const Color _lightErrorColor = Color(0xFFB00020);
  static const Color _lightOnPrimaryColor = Color(0xFFFFFFFF);
  static const Color _lightOnSecondaryColor = Color(0xFF000000);
  static const Color _lightOnBackgroundColor = Color(0xFF000000);
  static const Color _lightOnSurfaceColor = Color(0xFF000000);
  static const Color _lightOnErrorColor = Color(0xFFFFFFFF);

  // Dark theme colors
  static const Color _darkPrimaryColor = Color(0xFFBB86FC);
  static const Color _darkPrimaryVariant = Color(0xFF3700B3);
  static const Color _darkSecondaryColor = Color(0xFF03DAC6);
  static const Color _darkSecondaryVariant = Color(0xFF03DAC6);
  static const Color _darkBackgroundColor = Color(0xFF121212);
  static const Color _darkSurfaceColor = Color(0xFF1E1E1E);
  static const Color _darkErrorColor = Color(0xFFCF6679);
  static const Color _darkOnPrimaryColor = Color(0xFF000000);
  static const Color _darkOnSecondaryColor = Color(0xFF000000);
  static const Color _darkOnBackgroundColor = Color(0xFFFFFFFF);
  static const Color _darkOnSurfaceColor = Color(0xFFFFFFFF);
  static const Color _darkOnErrorColor = Color(0xFF000000);

  /// Get light theme
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: const ColorScheme.light(
        primary: _lightPrimaryColor,
        primaryContainer: _lightPrimaryVariant,
        secondary: _lightSecondaryColor,
        secondaryContainer: _lightSecondaryVariant,
        background: _lightBackgroundColor,
        surface: _lightSurfaceColor,
        error: _lightErrorColor,
        onPrimary: _lightOnPrimaryColor,
        onSecondary: _lightOnSecondaryColor,
        onBackground: _lightOnBackgroundColor,
        onSurface: _lightOnSurfaceColor,
        onError: _lightOnErrorColor,
      ),
      textTheme: _textTheme,
      appBarTheme: const AppBarTheme(
        elevation: 0,
        centerTitle: true,
        backgroundColor: _lightPrimaryColor,
        foregroundColor: _lightOnPrimaryColor,
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: _lightPrimaryColor,
        foregroundColor: _lightOnPrimaryColor,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: _lightPrimaryColor,
          foregroundColor: _lightOnPrimaryColor,
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: _lightPrimaryColor,
          side: const BorderSide(color: _lightPrimaryColor),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: _lightPrimaryColor,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Colors.grey),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.grey.shade400),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: _lightPrimaryColor, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: _lightErrorColor),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: _lightErrorColor, width: 2),
        ),
        filled: true,
        fillColor: Colors.grey.shade50,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      ),
      cardTheme: CardTheme(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        margin: const EdgeInsets.all(8),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: Colors.grey.shade200,
        disabledColor: Colors.grey.shade300,
        selectedColor: _lightPrimaryColor.withOpacity(0.2),
        secondarySelectedColor: _lightPrimaryColor,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        labelStyle: const TextStyle(color: Colors.black87),
        secondaryLabelStyle: const TextStyle(color: Colors.white),
        brightness: Brightness.light,
      ),
      dividerTheme: DividerThemeData(
        color: Colors.grey.shade300,
        thickness: 1,
        space: 1,
      ),
    );
  }

  /// Get dark theme
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: const ColorScheme.dark(
        primary: _darkPrimaryColor,
        primaryContainer: _darkPrimaryVariant,
        secondary: _darkSecondaryColor,
        secondaryContainer: _darkSecondaryVariant,
        background: _darkBackgroundColor,
        surface: _darkSurfaceColor,
        error: _darkErrorColor,
        onPrimary: _darkOnPrimaryColor,
        onSecondary: _darkOnSecondaryColor,
        onBackground: _darkOnBackgroundColor,
        onSurface: _darkOnSurfaceColor,
        onError: _darkOnErrorColor,
      ),
      textTheme: _textTheme.apply(
        bodyColor: _darkOnBackgroundColor,
        displayColor: _darkOnBackgroundColor,
      ),
      appBarTheme: const AppBarTheme(
        elevation: 0,
        centerTitle: true,
        backgroundColor: _darkSurfaceColor,
        foregroundColor: _darkOnSurfaceColor,
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: _darkPrimaryColor,
        foregroundColor: _darkOnPrimaryColor,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: _darkPrimaryColor,
          foregroundColor: _darkOnPrimaryColor,
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: _darkPrimaryColor,
          side: const BorderSide(color: _darkPrimaryColor),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: _darkPrimaryColor,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Colors.grey),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.grey.shade700),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: _darkPrimaryColor, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: _darkErrorColor),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: _darkErrorColor, width: 2),
        ),
        filled: true,
        fillColor: Colors.grey.shade900,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      ),
      cardTheme: CardTheme(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        margin: const EdgeInsets.all(8),
        color: _darkSurfaceColor,
      ),
      chipTheme: ChipThemeData(
        backgroundColor: Colors.grey.shade800,
        disabledColor: Colors.grey.shade700,
        selectedColor: _darkPrimaryColor.withOpacity(0.2),
        secondarySelectedColor: _darkPrimaryColor,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        labelStyle: const TextStyle(color: Colors.white),
        secondaryLabelStyle: const TextStyle(color: Colors.black),
        brightness: Brightness.dark,
      ),
      dividerTheme: DividerThemeData(
        color: Colors.grey.shade800,
        thickness: 1,
        space: 1,
      ),
    );
  }

  // Text theme
  static final TextTheme _textTheme = TextTheme(
    displayLarge: GoogleFonts.poppins(
      fontSize: 96,
      fontWeight: FontWeight.w300,
      letterSpacing: -1.5,
    ),
    displayMedium: GoogleFonts.poppins(
      fontSize: 60,
      fontWeight: FontWeight.w300,
      letterSpacing: -0.5,
    ),
    displaySmall: GoogleFonts.poppins(
      fontSize: 48,
      fontWeight: FontWeight.w400,
    ),
    headlineMedium: GoogleFonts.poppins(
      fontSize: 34,
      fontWeight: FontWeight.w400,
      letterSpacing: 0.25,
    ),
    headlineSmall: GoogleFonts.poppins(
      fontSize: 24,
      fontWeight: FontWeight.w400,
    ),
    titleLarge: GoogleFonts.poppins(
      fontSize: 20,
      fontWeight: FontWeight.w500,
      letterSpacing: 0.15,
    ),
    titleMedium: GoogleFonts.poppins(
      fontSize: 16,
      fontWeight: FontWeight.w400,
      letterSpacing: 0.15,
    ),
    titleSmall: GoogleFonts.poppins(
      fontSize: 14,
      fontWeight: FontWeight.w500,
      letterSpacing: 0.1,
    ),
    bodyLarge: GoogleFonts.poppins(
      fontSize: 16,
      fontWeight: FontWeight.w400,
      letterSpacing: 0.5,
    ),
    bodyMedium: GoogleFonts.poppins(
      fontSize: 14,
      fontWeight: FontWeight.w400,
      letterSpacing: 0.25,
    ),
    labelLarge: GoogleFonts.poppins(
      fontSize: 14,
      fontWeight: FontWeight.w500,
      letterSpacing: 1.25,
    ),
    bodySmall: GoogleFonts.poppins(
      fontSize: 12,
      fontWeight: FontWeight.w400,
      letterSpacing: 0.4,
    ),
    labelSmall: GoogleFonts.poppins(
      fontSize: 10,
      fontWeight: FontWeight.w400,
      letterSpacing: 1.5,
    ),
  );

  /// Get text theme with custom font family
  static TextTheme getTextTheme(String fontFamily) {
    return _textTheme.apply(
      fontFamily: fontFamily,
    );
  }

  /// Get theme based on brightness
  static ThemeData getTheme(Brightness brightness) {
    return brightness == Brightness.dark ? darkTheme : lightTheme;
  }

  /// Check if current theme is dark
  static bool isDarkTheme(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark;
  }

  /// Get text color based on background color
  static Color getTextColor(Color backgroundColor) {
    // Calculate the perceptive luminance (aka luma) - human eye favors green color
    final double luma = (0.299 * backgroundColor.red + 0.587 * backgroundColor.green + 0.114 * backgroundColor.blue) / 255;
    // Return black for bright colors, white for dark colors
    return luma > 0.5 ? Colors.black : Colors.white;
  }

  /// Get contrast color
  static Color getContrastColor(Color color) {
    // Calculate the perceptive luminance (aka luma) - human eye favors green color
    final double luma = (0.299 * color.red + 0.587 * color.green + 0.114 * color.blue) / 255;
    // Return black for bright colors, white for dark colors
    return luma > 0.5 ? Colors.black : Colors.white;
  }

  /// Get color with opacity
  static Color withOpacity(Color color, double opacity) {
    return color.withOpacity(opacity.clamp(0.0, 1.0));
  }

  /// Get primary color with opacity
  static Color primaryWithOpacity(BuildContext context, double opacity) {
    return Theme.of(context).primaryColor.withOpacity(opacity.clamp(0.0, 1.0));
  }

  /// Get text style with custom color and weight
  static TextStyle getTextStyle({
    required BuildContext context,
    double? fontSize,
    FontWeight? fontWeight,
    Color? color,
    double? letterSpacing,
    double? height,
    TextDecoration? decoration,
  }) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final baseStyle = textTheme.bodyMedium ?? const TextStyle();

    return baseStyle.copyWith(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color ?? theme.textTheme.bodyMedium?.color,
      letterSpacing: letterSpacing,
      height: height,
      decoration: decoration,
    );
  }

  /// Get title text style
  static TextStyle titleStyle(BuildContext context, {Color? color}) {
    final theme = Theme.of(context);
    return theme.textTheme.titleLarge?.copyWith(
          color: color ?? theme.textTheme.titleLarge?.color,
          fontWeight: FontWeight.bold,
        ) ??
        const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
        );
  }

  /// Get subtitle text style
  static TextStyle subtitleStyle(BuildContext context, {Color? color}) {
    final theme = Theme.of(context);
    return theme.textTheme.titleMedium?.copyWith(
          color: color ?? theme.textTheme.titleMedium?.color,
          fontWeight: FontWeight.w500,
        ) ??
        const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
        );
  }

  /// Get body text style
  static TextStyle bodyStyle(BuildContext context, {Color? color}) {
    final theme = Theme.of(context);
    return theme.textTheme.bodyMedium?.copyWith(
          color: color ?? theme.textTheme.bodyMedium?.color,
        ) ??
        const TextStyle(
          fontSize: 14,
        );
  }

  /// Get caption text style
  static TextStyle captionStyle(BuildContext context, {Color? color}) {
    final theme = Theme.of(context);
    return theme.textTheme.bodySmall?.copyWith(
          color: color ?? theme.textTheme.bodySmall?.color,
        ) ??
        const TextStyle(
          fontSize: 12,
        );
  }

  /// Get button text style
  static TextStyle buttonStyle(BuildContext context, {Color? color}) {
    final theme = Theme.of(context);
    return theme.textTheme.labelLarge?.copyWith(
          color: color ?? theme.textTheme.labelLarge?.color,
          fontWeight: FontWeight.w600,
        ) ??
        const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
        );
  }

  /// Get card elevation based on theme
  static double getCardElevation(BuildContext context) {
    return isDarkTheme(context) ? 4.0 : 2.0;
  }

  /// Get app bar elevation
  static double getAppBarElevation() {
    return 0.0; // Material 3 recommends 0 elevation for app bars
  }

  /// Get dialog shape
  static ShapeBorder getDialogShape() {
    return RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16.0),
    );
  }

  /// Get bottom sheet shape
  static ShapeBorder getBottomSheetShape() {
    return const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(16.0)),
    );
  }

  /// Get snackbar behavior
  static SnackBarBehavior getSnackBarBehavior() {
    return SnackBarBehavior.fixed;
  }

  /// Get snackbar duration
  static Duration getSnackBarDuration() {
    return const Duration(seconds: 4);
  }

  /// Get animation duration
  static Duration getAnimationDuration() {
    return const Duration(milliseconds: 300);
  }

  /// Get page transition duration
  static Duration getPageTransitionDuration() {
    return const Duration(milliseconds: 250);
  }

  /// Get page transition curve
  static Curve getPageTransitionCurve() {
    return Curves.easeInOut;
  }
}
