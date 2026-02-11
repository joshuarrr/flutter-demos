import 'package:flutter/material.dart';

/// Brand palette extracted from the Drops design system.
///
/// These are referenced by [ColorScheme] definitions and component themes.
/// Never use directly in widgets — prefer [Theme.of(context).colorScheme].
class DropsBrandColors {
  DropsBrandColors._();

  /// Hot pink primary — buttons, selections, accents.
  static const primary = Color(0xFFE617BF);

  /// Teal accent — links, secondary actions.
  static const teal = Color(0xFF149094);

  /// Dark navy background.
  static const backgroundDark = Color(0xFF030D1C);

  /// Slightly lighter dark navy surface.
  static const surfaceDark = Color(0xFF081229);

  /// Sheet / card background.
  static const sheetDark = Color(0xFF081229);

  /// Tertiary surface — dark blue-gray.
  static const tertiary = Color(0xFF212B3D);

  /// Alert / destructive red.
  static const error = Color(0xFFD9173B);

  /// Confirm / success green-teal.
  static const confirm = Color(0xFF29B38A);

  /// Accent purple (overlays, genre tags).
  static const accentPurple = Color(0xFF593373);

  /// Notification badge yellow.
  static const notificationYellow = Color(0xFFE4CE53);

  /// Dark red/burgundy — used for the storybook catalog tile in the demo list.
  static const catalogTileBurgundy = Color(0xFF251419);
}
