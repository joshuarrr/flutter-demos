import 'package:flutter/material.dart';

import 'package:flutter_demos/core/constants/spacing.dart';
import 'package:flutter_demos/demos/bottom_sheet_demo/domain/entities/bottom_sheet_item.dart';
import 'package:flutter_demos/demos/bottom_sheet_demo/presentation/widgets/list_item.dart';

/// A list with an optional header and rows built from [ListItem].
///
/// Optional [scrollController] for use inside [DraggableScrollableSheet];
/// when null, list is non-scrolling and shrink-wraps.
class ItemsList extends StatelessWidget {
  final String? header;

  final List<BottomSheetItem> items;

  final ScrollController? scrollController;

  const ItemsList({
    super.key,
    this.header,
    required this.items,
    this.scrollController,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (header != null)
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.sm,
            ),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                header!,
                style: theme.textTheme.titleLarge,
                textAlign: TextAlign.left,
              ),
            ),
          ),
        Flexible(
          child: ListView.builder(
            controller: scrollController,
            shrinkWrap: scrollController == null,
            physics: scrollController == null
                ? const ClampingScrollPhysics()
                : null,
            itemCount: items.length,
            itemBuilder: (context, index) {
              final item = items[index];
              return ListItem(
                leadingLabel: '${index + 1}',
                title: item.title,
                subtitle: item.subtitle,
              );
            },
          ),
        ),
      ],
    );
  }
}
