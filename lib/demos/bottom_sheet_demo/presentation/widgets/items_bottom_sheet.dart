import 'package:flutter/material.dart';

/// Bottom sheet content wrapper: [SafeArea] + child.
///
/// Compose with [ItemsList] (or any content) as child. Used inside
/// [showModalBottomSheet] and optionally [DraggableScrollableSheet].
class ItemsBottomSheet extends StatelessWidget {
  final Widget child;

  const ItemsBottomSheet({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: child,
    );
  }
}
