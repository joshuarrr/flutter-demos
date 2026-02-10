import 'package:flutter/material.dart';

import 'package:flutter_demos/core/constants/radii.dart';
import 'package:flutter_demos/core/constants/spacing.dart';
import 'package:flutter_demos/core/theme/brand_colors.dart';
import 'package:flutter_demos/core/theme/color_schemes.dart';
import 'package:flutter_demos/core/theme/typography.dart';

/// Dark [ThemeData] built from the Drops design system.
ThemeData dropsDarkTheme() {
  final darkText = dropsTextTheme.apply(
    bodyColor: Colors.white,
    displayColor: Colors.white,
  );

  return ThemeData(
    useMaterial3: true,
    colorScheme: darkColorScheme,
    textTheme: darkText,
    scaffoldBackgroundColor: DropsBrandColors.backgroundDark,
    appBarTheme: _darkAppBarTheme,
    cardTheme: _surfaceCardTheme(DropsBrandColors.surfaceDark),
    bottomSheetTheme: _darkBottomSheetTheme,
    dialogTheme: _surfaceDialogTheme(DropsBrandColors.surfaceDark),
    filledButtonTheme: _filledButtonTheme(),
    outlinedButtonTheme: _outlinedButtonTheme(Colors.white),
    textButtonTheme: _darkTextButtonTheme(),
    inputDecorationTheme: _darkInputTheme(darkText),
    checkboxTheme: _checkboxTheme(Colors.white.withAlpha(92)),
    chipTheme: _darkChipTheme(darkText),
    dividerTheme: DividerThemeData(color: Colors.white.withAlpha(20)),
    snackBarTheme: _darkSnackBarTheme(darkText),
  );
}

/// Light [ThemeData] built from the Drops design system.
ThemeData dropsLightTheme() {
  const onSurface = Color(0xFF1C2E2C);
  final lightText = dropsTextTheme.apply(
    bodyColor: onSurface,
    displayColor: onSurface,
  );

  return ThemeData(
    useMaterial3: true,
    colorScheme: lightColorScheme,
    textTheme: lightText,
    cardTheme: _surfaceCardTheme(null),
    bottomSheetTheme: _lightBottomSheetTheme,
    dialogTheme: _surfaceDialogTheme(null),
    filledButtonTheme: _filledButtonTheme(),
    outlinedButtonTheme: _outlinedButtonTheme(onSurface),
    textButtonTheme: _lightTextButtonTheme(onSurface),
    inputDecorationTheme: _lightInputTheme(lightText, onSurface),
    checkboxTheme: _checkboxTheme(onSurface.withAlpha(92)),
    chipTheme: _lightChipTheme(lightText, onSurface),
    snackBarTheme: _lightSnackBarTheme,
  );
}

// ---------------------------------------------------------------------------
// App bar
// ---------------------------------------------------------------------------

const _darkAppBarTheme = AppBarTheme(
  backgroundColor: DropsBrandColors.backgroundDark,
  foregroundColor: Colors.white,
  elevation: 0,
);

// ---------------------------------------------------------------------------
// Surfaces (card, dialog, bottom sheet)
// ---------------------------------------------------------------------------

CardThemeData _surfaceCardTheme(Color? color) => CardThemeData(
      color: color,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(DropsRadii.cornerMD),
      ),
    );

DialogThemeData _surfaceDialogTheme(Color? color) => DialogThemeData(
      backgroundColor: color,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(DropsRadii.cornerXL),
      ),
    );

const _darkBottomSheetTheme = BottomSheetThemeData(
  backgroundColor: DropsBrandColors.sheetDark,
  shape: RoundedRectangleBorder(
    borderRadius:
        BorderRadius.vertical(top: Radius.circular(DropsRadii.cornerXL)),
  ),
  dragHandleColor: Color(0xFF686C7D),
);

const _lightBottomSheetTheme = BottomSheetThemeData(
  shape: RoundedRectangleBorder(
    borderRadius:
        BorderRadius.vertical(top: Radius.circular(DropsRadii.cornerXL)),
  ),
);

// ---------------------------------------------------------------------------
// Buttons
// ---------------------------------------------------------------------------

FilledButtonThemeData _filledButtonTheme() => FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: DropsBrandColors.primary,
        foregroundColor: Colors.white,
        disabledBackgroundColor: DropsBrandColors.primary.withAlpha(128),
        disabledForegroundColor: Colors.white.withAlpha(128),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(DropsRadii.textField),
        ),
      ),
    );

OutlinedButtonThemeData _outlinedButtonTheme(Color foreground) =>
    OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: foreground,
        side: BorderSide(color: foreground.withAlpha(92)),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(DropsRadii.textField),
        ),
      ),
    );

TextButtonThemeData _darkTextButtonTheme() => TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: Colors.white,
        backgroundColor: DropsBrandColors.tertiary,
        disabledBackgroundColor: DropsBrandColors.tertiary.withAlpha(128),
        disabledForegroundColor: Colors.white.withAlpha(128),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(DropsRadii.textField),
        ),
      ),
    );

TextButtonThemeData _lightTextButtonTheme(Color foreground) =>
    TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: foreground,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(DropsRadii.textField),
        ),
      ),
    );

// ---------------------------------------------------------------------------
// Input decoration
// ---------------------------------------------------------------------------

InputDecorationTheme _darkInputTheme(TextTheme text) => InputDecorationTheme(
      filled: true,
      fillColor: DropsBrandColors.tertiary,
      hintStyle: text.bodyMedium?.copyWith(color: Colors.white.withAlpha(128)),
      contentPadding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.md,
      ),
      border: _inputBorder(Colors.white.withAlpha(20)),
      enabledBorder: _inputBorder(Colors.white.withAlpha(20)),
      focusedBorder: _inputBorder(Colors.white.withAlpha(92)),
      errorBorder: _inputBorder(DropsBrandColors.error),
      disabledBorder: _inputBorder(null),
    );

InputDecorationTheme _lightInputTheme(TextTheme text, Color onSurface) =>
    InputDecorationTheme(
      filled: true,
      fillColor: const Color(0xFFE8E8E8),
      hintStyle: text.bodyMedium?.copyWith(color: onSurface.withAlpha(128)),
      contentPadding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.md,
      ),
      border: _inputBorder(onSurface.withAlpha(20)),
      enabledBorder: _inputBorder(onSurface.withAlpha(20)),
      focusedBorder: _inputBorder(onSurface.withAlpha(92)),
      errorBorder: _inputBorder(DropsBrandColors.error),
      disabledBorder: _inputBorder(null),
    );

OutlineInputBorder _inputBorder(Color? color) => OutlineInputBorder(
      borderRadius: BorderRadius.circular(DropsRadii.textField),
      borderSide: color != null ? BorderSide(color: color) : BorderSide.none,
    );

// ---------------------------------------------------------------------------
// Checkbox
// ---------------------------------------------------------------------------

CheckboxThemeData _checkboxTheme(Color side) => CheckboxThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return DropsBrandColors.primary;
        }
        return Colors.transparent;
      }),
      checkColor: const WidgetStatePropertyAll(Colors.white),
      side: BorderSide(color: side),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(DropsRadii.cornerSM),
      ),
    );

// ---------------------------------------------------------------------------
// Chips
// ---------------------------------------------------------------------------

ChipThemeData _darkChipTheme(TextTheme text) => ChipThemeData(
      backgroundColor: Colors.white.withAlpha(26),
      selectedColor: Colors.white.withAlpha(204),
      labelStyle: text.bodySmall,
      secondaryLabelStyle:
          text.bodySmall?.copyWith(color: const Color(0xFF1C2E2C)),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(DropsRadii.textField),
      ),
      side: BorderSide.none,
    );

ChipThemeData _lightChipTheme(TextTheme text, Color onSurface) =>
    ChipThemeData(
      backgroundColor: onSurface.withAlpha(26),
      selectedColor: DropsBrandColors.primary.withAlpha(204),
      labelStyle: text.bodySmall,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(DropsRadii.textField),
      ),
      side: BorderSide.none,
    );

// ---------------------------------------------------------------------------
// Snackbar
// ---------------------------------------------------------------------------

SnackBarThemeData _darkSnackBarTheme(TextTheme text) => SnackBarThemeData(
      backgroundColor: DropsBrandColors.tertiary,
      contentTextStyle: text.bodyMedium,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(DropsRadii.cornerMD),
      ),
      behavior: SnackBarBehavior.floating,
    );

final _lightSnackBarTheme = SnackBarThemeData(
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(DropsRadii.cornerMD),
  ),
  behavior: SnackBarBehavior.floating,
);
