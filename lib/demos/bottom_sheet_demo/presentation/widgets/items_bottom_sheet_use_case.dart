import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import 'package:flutter_demos/demos/bottom_sheet_demo/presentation/widgets/items_bottom_sheet.dart';
import 'package:flutter_demos/demos/bottom_sheet_demo/presentation/widgets/items_list.dart';

@widgetbook.UseCase(name: 'Default', type: ItemsBottomSheet)
Widget defaultItemsBottomSheet(BuildContext context) {
  final itemCount = context.knobs.int.slider(
    label: 'Item count',
    initialValue: 5,
    min: 1,
    max: 30,
  );
  return ItemsBottomSheet(
    child: ItemsList(
      header: '$itemCount ${itemCount == 1 ? 'Item' : 'Items'}',
      itemCount: itemCount,
    ),
  );
}
