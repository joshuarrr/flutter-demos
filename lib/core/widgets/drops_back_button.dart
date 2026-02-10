import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:flutter_demos/core/constants/sizing.dart';
import 'package:flutter_demos/core/widgets/tertiary_circle_button.dart';

/// Drops-style circular back button for use as [AppBar.leading].
///
/// Renders a tertiary circle disk with a back chevron icon.
/// Pops the current route on tap via [GoRouter].
class DropsBackButton extends StatelessWidget {
  const DropsBackButton({super.key});

  @override
  Widget build(BuildContext context) {
    return TertiaryCircleButton(
      onTap: () => context.pop(),
      child: Icon(
        Icons.arrow_back_ios_new,
        size: AppSizing.iconSmall,
        color: Theme.of(context).colorScheme.onSurface,
      ),
    );
  }
}
