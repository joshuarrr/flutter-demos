/// Semantic viewport breakpoints for responsive layouts.
///
/// Use with [LayoutBuilder] or [MediaQuery] to adapt navigation and layout
/// (e.g. bottom nav on mobile, rail or top nav on desktop).
class AppBreakpoints {
  AppBreakpoints._();

  /// Small: phones (< 600 logical pixels wide).
  static const double small = 600.0;

  /// Medium: tablets, small desktops (< 900 logical pixels wide).
  static const double medium = 900.0;

  /// Large: desktops (>= 1200 logical pixels wide).
  static const double large = 1200.0;
}
