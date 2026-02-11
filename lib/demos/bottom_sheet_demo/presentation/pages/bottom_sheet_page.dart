import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';

import 'package:flutter_demos/core/constants/spacing.dart';
import 'package:flutter_demos/core/widgets/drops_back_button.dart';
import 'package:flutter_demos/demos/bottom_sheet_demo/presentation/cubit/hello_cubit.dart';
import 'package:flutter_demos/demos/bottom_sheet_demo/presentation/widgets/items_bottom_sheet.dart';
import 'package:flutter_demos/demos/bottom_sheet_demo/presentation/widgets/items_list.dart';

/// Screen for the bottom sheet demo.
///
/// Provides [HelloCubit] via [BlocProvider] to validate the full DI + data
/// flow, then displays buttons that open bottom sheets of varying sizes.
class BottomSheetPage extends StatelessWidget {
  const BottomSheetPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => GetIt.I<HelloCubit>()..loadMessage(),
      child: Scaffold(
        appBar: AppBar(
          leading: const DropsBackButton(),
          title: const Text('Bottom Sheets'),
        ),
        body: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _sheetButton(context, label: '1 Item', itemCount: 1),
              const SizedBox(height: AppSpacing.sm),
              _sheetButton(context, label: '3 Items', itemCount: 3),
              const SizedBox(height: AppSpacing.sm),
              _sheetButton(context, label: '5 Items', itemCount: 5),
              const SizedBox(height: AppSpacing.sm),
              _sheetButton(context, label: '15 Items', itemCount: 15),
              const SizedBox(height: AppSpacing.sm),
              _sheetButton(context, label: '30 Items (full)', itemCount: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _sheetButton(
    BuildContext context, {
    required String label,
    required int itemCount,
  }) {
    return FilledButton(
      onPressed: () => _showItemsSheet(context, itemCount: itemCount),
      child: Text(label),
    );
  }

  void _showItemsSheet(BuildContext context, {required int itemCount}) {
    final isFullHeight = itemCount >= 30;
    final header =
        '$itemCount ${itemCount == 1 ? 'Item' : 'Items'}';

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
                  itemCount: itemCount,
                  scrollController: scrollController,
                ),
              ),
            )
          : ItemsBottomSheet(
              child: ItemsList(
                header: header,
                itemCount: itemCount,
              ),
            ),
    );
  }
}
