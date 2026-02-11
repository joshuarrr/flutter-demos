import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';

import 'package:flutter_demos/core/constants/spacing.dart';
import 'package:flutter_demos/core/widgets/drops_back_button.dart';
import 'package:flutter_demos/demos/bottom_sheet_demo/domain/entities/bottom_sheet_item.dart';
import 'package:flutter_demos/demos/bottom_sheet_demo/presentation/cubit/bottom_sheet_cubit.dart';
import 'package:flutter_demos/demos/bottom_sheet_demo/presentation/cubit/bottom_sheet_state.dart';
import 'package:flutter_demos/demos/bottom_sheet_demo/presentation/widgets/items_bottom_sheet.dart';
import 'package:flutter_demos/demos/bottom_sheet_demo/presentation/widgets/items_list.dart';

/// Preset item counts for the bottom sheet demo buttons.
const List<int> _presetItemCounts = [1, 3, 5, 15, 30];

/// Item count at which the sheet is shown full-height (draggable).
const int _fullHeightItemCount = 30;

/// Screen for the bottom sheet demo.
///
/// Provides [BottomSheetCubit] via [BlocProvider]. Data flows from repository
/// through use case into cubit state; the page consumes state and passes
/// item lists into bottom sheets.
class BottomSheetPage extends StatelessWidget {
  const BottomSheetPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => GetIt.I<BottomSheetCubit>()..loadItems(),
      child: Scaffold(
        appBar: AppBar(
          leading: const DropsBackButton(),
          title: const Text('Bottom Sheets'),
        ),
        body: BlocBuilder<BottomSheetCubit, BottomSheetState>(
          builder: (context, state) {
            return state.when(
              initial: () => const Center(child: CircularProgressIndicator()),
              loading: () => const Center(child: CircularProgressIndicator()),
              loaded: (items) => _buildLoadedBody(context, items),
              error: (failure) => Center(
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Text(
                    failure.message,
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildLoadedBody(BuildContext context, List<BottomSheetItem> items) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var i = 0; i < _presetItemCounts.length; i++) ...[
            if (i > 0) const SizedBox(height: AppSpacing.sm),
            _sheetButton(
              context,
              items: items,
              count: _presetItemCounts[i],
            ),
          ],
        ],
      ),
    );
  }

  Widget _sheetButton(
    BuildContext context, {
    required List<BottomSheetItem> items,
    required int count,
  }) {
    final label = count == 1
        ? '1 Item'
        : count == _fullHeightItemCount
            ? '30 Items (full)'
            : '$count Items';
    return FilledButton(
      onPressed: () => _showItemsSheet(context, items: items, count: count),
      child: Text(label),
    );
  }

  void _showItemsSheet(
    BuildContext context, {
    required List<BottomSheetItem> items,
    required int count,
  }) {
    final subset = items.take(count).toList();
    final isFullHeight = count >= _fullHeightItemCount;
    final header =
        '$count ${count == 1 ? 'Item' : 'Items'}';

    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: isFullHeight,
      builder: (_) => isFullHeight
          ? DraggableScrollableSheet(
              expand: false,
              initialChildSize: 0.93,
              maxChildSize: 0.93,
              minChildSize: 0.4,
              builder: (context, scrollController) => ItemsBottomSheet(
                child: ItemsList(
                  header: header,
                  items: subset,
                  scrollController: scrollController,
                ),
              ),
            )
          : ItemsBottomSheet(
              child: ItemsList(
                header: header,
                items: subset,
              ),
            ),
    );
  }
}
