import 'package:flutter/material.dart';

import 'package:flutter_demos/core/theme/brand_colors.dart';

/// Dark [ColorScheme] derived from the Drops brand palette.
const darkColorScheme = ColorScheme(
  brightness: Brightness.dark,
  primary: DropsBrandColors.primary,
  onPrimary: Colors.white,
  secondary: DropsBrandColors.teal,
  onSecondary: Colors.white,
  tertiary: DropsBrandColors.accentPurple,
  onTertiary: Colors.white,
  error: DropsBrandColors.error,
  onError: Colors.white,
  surface: DropsBrandColors.surfaceDark,
  onSurface: Colors.white,
  surfaceContainerLowest: DropsBrandColors.backgroundDark,
  surfaceContainerLow: DropsBrandColors.surfaceDark,
  surfaceContainer: DropsBrandColors.tertiary,
  surfaceContainerHigh: Color(0xFF2A3550),
  surfaceContainerHighest: Color(0xFF354060),
  outline: Color(0x14FFFFFF),
  outlineVariant: Color(0x59FFFFFF),
);

/// Light [ColorScheme] derived from the Drops brand palette.
const lightColorScheme = ColorScheme(
  brightness: Brightness.light,
  primary: DropsBrandColors.primary,
  onPrimary: Colors.white,
  secondary: DropsBrandColors.teal,
  onSecondary: Colors.white,
  tertiary: DropsBrandColors.accentPurple,
  onTertiary: Colors.white,
  error: DropsBrandColors.error,
  onError: Colors.white,
  surface: Color(0xFFF5F5F5),
  onSurface: Color(0xFF1C2E2C),
  surfaceContainerLowest: Colors.white,
  surfaceContainerLow: Color(0xFFF0F0F0),
  surfaceContainer: Color(0xFFE8E8E8),
  surfaceContainerHigh: Color(0xFFDDDDDD),
  surfaceContainerHighest: Color(0xFFD0D0D0),
  outline: Color(0x14000000),
  outlineVariant: Color(0x59000000),
);
