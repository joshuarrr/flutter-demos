import 'package:flutter/material.dart';

import 'package:flutter_demos/core/constants/spacing.dart';

/// Bottom sheet body displaying a list of placeholder items.
///
/// Wraps content to fit small lists; scrolls for larger ones.
class ItemsBottomSheet extends StatelessWidget {
  final int itemCount;
  final ScrollController? scrollController;

  const ItemsBottomSheet({
    super.key,
    required this.itemCount,
    this.scrollController,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.sm,
            ),
            child: Text(
              '$itemCount ${itemCount == 1 ? 'Item' : 'Items'}',
              style: theme.textTheme.titleLarge,
            ),
          ),
          Flexible(
            child: ListView.builder(
              controller: scrollController,
              shrinkWrap: scrollController == null,
              physics: scrollController == null
                  ? const ClampingScrollPhysics()
                  : null,
              itemCount: itemCount,
              itemBuilder: (context, index) => ListTile(
                leading: CircleAvatar(
                  backgroundColor: theme.colorScheme.primary,
                  child: Text(
                    '${index + 1}',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onPrimary,
                    ),
                  ),
                ),
                title: Text('Item ${index + 1}'),
                subtitle: Text('Description for item ${index + 1}'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
