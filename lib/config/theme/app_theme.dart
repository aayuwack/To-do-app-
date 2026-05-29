import 'package:flutter/material.dart';
import 'package:flex_color_scheme/flex_color_scheme.dart';
import 'package:google_fonts/google_fonts.dart';

@immutable
class AppTheme {
  //private constructor to prevent instantiation
  const AppTheme._();

  static final light = FlexThemeData.light(
    scheme: FlexScheme.mandyRed,
    useMaterial3: true,
    visualDensity: FlexColorScheme.comfortablePlatformDensity,
    fontFamily: GoogleFonts.dekko().fontFamily,
    subThemesData: const FlexSubThemesData(
      blendOnLevel: 20,
      blendOnColors: false,
      inputDecoratorBorderType: FlexInputBorderType.outline,
      inputDecoratorUnfocusedBorderIsColored: false,
    ),
  );

  static final dark = FlexThemeData.dark(
    scheme: FlexScheme.mandyRed,
    useMaterial3: true,
    visualDensity: FlexColorScheme.comfortablePlatformDensity,
    fontFamily: GoogleFonts.dekko().fontFamily,
    subThemesData: const FlexSubThemesData(
      blendOnLevel: 40,
      blendOnColors: false,
      inputDecoratorBorderType: FlexInputBorderType.outline,
      inputDecoratorUnfocusedBorderIsColored: false,
    ),
  );

  static ThemeData get lightTheme => light;
  static ThemeData get darkTheme => dark;
}
