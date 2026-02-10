import 'package:flutter/material.dart';

/// Font family used throughout the Drops design system.
const dropsFontFamily = 'Inter';

/// Base [TextTheme] extracted from Drops header / body specs.
///
/// Colors are applied per-brightness in [app_theme.dart] via [TextTheme.apply].
const dropsTextTheme = TextTheme(
  // -- Headers (Inter Bold) --

  /// Header 1: 40 / 48.41
  headlineLarge: TextStyle(
    fontFamily: dropsFontFamily,
    fontSize: 40.0,
    height: 1.21,
    fontWeight: FontWeight.bold,
  ),

  /// Header 2: 28 / 33.89
  headlineMedium: TextStyle(
    fontFamily: dropsFontFamily,
    fontSize: 28.0,
    height: 1.21,
    fontWeight: FontWeight.bold,
  ),

  /// Header 3: 22 / 26.63
  headlineSmall: TextStyle(
    fontFamily: dropsFontFamily,
    fontSize: 22.0,
    height: 1.21,
    fontWeight: FontWeight.bold,
  ),

  /// Header 4: 20 / 24.20
  titleLarge: TextStyle(
    fontFamily: dropsFontFamily,
    fontSize: 20.0,
    height: 1.21,
    fontWeight: FontWeight.bold,
  ),

  // -- Body (Inter Regular) --

  /// Body large: 20 / 24.20
  bodyLarge: TextStyle(
    fontFamily: dropsFontFamily,
    fontSize: 20.0,
    height: 1.21,
    fontWeight: FontWeight.normal,
  ),

  /// Body regular: 16 / 19.36
  bodyMedium: TextStyle(
    fontFamily: dropsFontFamily,
    fontSize: 16.0,
    height: 1.21,
    fontWeight: FontWeight.normal,
  ),

  /// Body small: 14 / 16.94
  bodySmall: TextStyle(
    fontFamily: dropsFontFamily,
    fontSize: 14.0,
    height: 1.21,
    fontWeight: FontWeight.normal,
  ),

  // -- Labels (mapped from Body tiny / micro) --

  /// Body tiny: 12 / 14.52
  labelLarge: TextStyle(
    fontFamily: dropsFontFamily,
    fontSize: 12.0,
    height: 1.21,
    fontWeight: FontWeight.normal,
  ),

  /// Body micro: 10 / 12.10
  labelSmall: TextStyle(
    fontFamily: dropsFontFamily,
    fontSize: 10.0,
    height: 1.21,
    fontWeight: FontWeight.normal,
  ),
);
