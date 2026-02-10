import 'package:flutter/material.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import 'package:flutter_demos/core/widgets/drops_back_button.dart';

@widgetbook.UseCase(name: 'Default', type: DropsBackButton)
Widget defaultDropsBackButton(BuildContext context) {
  return const Center(child: DropsBackButton());
}
