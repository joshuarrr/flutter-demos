import 'package:flutter/material.dart';

import 'package:flutter_demos/core/constants/radii.dart';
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

    // -- App bar --
    appBarTheme: const AppBarTheme(
      backgroundColor: DropsBrandColors.backgroundDark,
      foregroundColor: Colors.white,
      elevation: 0,
    ),

    // -- Cards --
    cardTheme: CardThemeData(
      color: DropsBrandColors.surfaceDark,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(DropsRadii.cornerMD),
      ),
    ),

    // -- Bottom sheets --
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: DropsBrandColors.sheetDark,
      shape: RoundedRectangleBorder(
        borderRadius:
            BorderRadius.vertical(top: Radius.circular(DropsRadii.cornerXL)),
      ),
      dragHandleColor: Color(0xFF686C7D),
    ),

    // -- Dialogs --
    dialogTheme: DialogThemeData(
      backgroundColor: DropsBrandColors.surfaceDark,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(DropsRadii.cornerXL),
      ),
    ),

    // -- Filled button (primary) --
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: DropsBrandColors.primary,
        foregroundColor: Colors.white,
        disabledBackgroundColor: DropsBrandColors.primary.withAlpha(128),
        disabledForegroundColor: Colors.white.withAlpha(128),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(DropsRadii.textField),
        ),
      ),
    ),

    // -- Outlined button (secondary) --
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: Colors.white,
        side: BorderSide(color: Colors.white.withAlpha(92)),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(DropsRadii.textField),
        ),
      ),
    ),

    // -- Text button (tertiary) --
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: Colors.white,
        backgroundColor: DropsBrandColors.tertiary,
        disabledBackgroundColor: DropsBrandColors.tertiary.withAlpha(128),
        disabledForegroundColor: Colors.white.withAlpha(128),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(DropsRadii.textField),
        ),
      ),
    ),

    // -- Input / text fields --
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: DropsBrandColors.tertiary,
      hintStyle:
          darkText.bodyMedium?.copyWith(color: Colors.white.withAlpha(128)),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(DropsRadii.textField),
        borderSide: BorderSide(color: Colors.white.withAlpha(20)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(DropsRadii.textField),
        borderSide: BorderSide(color: Colors.white.withAlpha(20)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(DropsRadii.textField),
        borderSide: BorderSide(color: Colors.white.withAlpha(92)),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(DropsRadii.textField),
        borderSide: const BorderSide(color: DropsBrandColors.error),
      ),
      disabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(DropsRadii.textField),
        borderSide: BorderSide.none,
      ),
    ),

    // -- Checkbox --
    checkboxTheme: CheckboxThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return DropsBrandColors.primary;
        }
        return Colors.transparent;
      }),
      checkColor: const WidgetStatePropertyAll(Colors.white),
      side: BorderSide(color: Colors.white.withAlpha(92)),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(DropsRadii.cornerSM),
      ),
    ),

    // -- Chips (filter / choice) --
    chipTheme: ChipThemeData(
      backgroundColor: Colors.white.withAlpha(26),
      selectedColor: Colors.white.withAlpha(204),
      labelStyle: darkText.bodySmall,
      secondaryLabelStyle:
          darkText.bodySmall?.copyWith(color: const Color(0xFF1C2E2C)),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(DropsRadii.textField),
      ),
      side: BorderSide.none,
    ),

    // -- Divider --
    dividerTheme: DividerThemeData(color: Colors.white.withAlpha(20)),

    // -- Snackbar --
    snackBarTheme: SnackBarThemeData(
      backgroundColor: DropsBrandColors.tertiary,
      contentTextStyle: darkText.bodyMedium,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(DropsRadii.cornerMD),
      ),
      behavior: SnackBarBehavior.floating,
    ),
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

    // -- Cards --
    cardTheme: CardThemeData(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(DropsRadii.cornerMD),
      ),
    ),

    // -- Bottom sheets --
    bottomSheetTheme: const BottomSheetThemeData(
      shape: RoundedRectangleBorder(
        borderRadius:
            BorderRadius.vertical(top: Radius.circular(DropsRadii.cornerXL)),
      ),
    ),

    // -- Dialogs --
    dialogTheme: DialogThemeData(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(DropsRadii.cornerXL),
      ),
    ),

    // -- Filled button (primary) --
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: DropsBrandColors.primary,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(DropsRadii.textField),
        ),
      ),
    ),

    // -- Outlined button (secondary) --
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: onSurface,
        side: BorderSide(color: onSurface.withAlpha(92)),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(DropsRadii.textField),
        ),
      ),
    ),

    // -- Text button (tertiary) --
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: onSurface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(DropsRadii.textField),
        ),
      ),
    ),

    // -- Input / text fields --
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: const Color(0xFFE8E8E8),
      hintStyle:
          lightText.bodyMedium?.copyWith(color: onSurface.withAlpha(128)),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(DropsRadii.textField),
        borderSide: BorderSide(color: onSurface.withAlpha(20)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(DropsRadii.textField),
        borderSide: BorderSide(color: onSurface.withAlpha(20)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(DropsRadii.textField),
        borderSide: BorderSide(color: onSurface.withAlpha(92)),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(DropsRadii.textField),
        borderSide: const BorderSide(color: DropsBrandColors.error),
      ),
      disabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(DropsRadii.textField),
        borderSide: BorderSide.none,
      ),
    ),

    // -- Checkbox --
    checkboxTheme: CheckboxThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return DropsBrandColors.primary;
        }
        return Colors.transparent;
      }),
      checkColor: const WidgetStatePropertyAll(Colors.white),
      side: BorderSide(color: onSurface.withAlpha(92)),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(DropsRadii.cornerSM),
      ),
    ),

    // -- Chips --
    chipTheme: ChipThemeData(
      backgroundColor: onSurface.withAlpha(26),
      selectedColor: DropsBrandColors.primary.withAlpha(204),
      labelStyle: lightText.bodySmall,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(DropsRadii.textField),
      ),
      side: BorderSide.none,
    ),

    // -- Snackbar --
    snackBarTheme: SnackBarThemeData(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(DropsRadii.cornerMD),
      ),
      behavior: SnackBarBehavior.floating,
    ),
  );
}
