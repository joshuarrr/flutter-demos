import 'package:flutter/material.dart';

import 'package:flutter_demos/core/constants/sizing.dart';

/// A circular button with tertiary surface background and a subtle outline,
/// matching the Drops design system's `TertiaryStyledContainer`.
///
/// Colors are pulled from [Theme], so it adapts to light/dark mode:
/// - background → [ColorScheme.surfaceContainer]
/// - border → [ColorScheme.outline]
class TertiaryCircleButton extends StatelessWidget {
  final Widget child;
  final VoidCallback? onTap;
  final double size;

  const TertiaryCircleButton({
    super.key,
    required this.child,
    this.onTap,
    this.size = AppSizing.buttonSmall,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: SizedBox.square(
        dimension: AppSizing.buttonStandard,
        child: Center(
          child: Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainer,
              shape: BoxShape.circle,
              border: Border.all(
                color: colorScheme.outline,
              ),
            ),
            child: Center(child: child),
          ),
        ),
      ),
    );
  }
}
