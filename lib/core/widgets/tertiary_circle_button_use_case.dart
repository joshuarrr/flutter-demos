import 'package:flutter/material.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import 'package:flutter_demos/core/constants/sizing.dart';
import 'package:flutter_demos/core/widgets/tertiary_circle_button.dart';

@widgetbook.UseCase(name: 'Default', type: TertiaryCircleButton)
Widget defaultTertiaryCircleButton(BuildContext context) {
  return Center(
    child: TertiaryCircleButton(
      onTap: () {},
      child: Icon(
        Icons.arrow_back_ios_new,
        size: AppSizing.iconSmall,
        color: Theme.of(context).colorScheme.onSurface,
      ),
    ),
  );
}

@widgetbook.UseCase(name: 'Large', type: TertiaryCircleButton)
Widget largeTertiaryCircleButton(BuildContext context) {
  return Center(
    child: TertiaryCircleButton(
      size: AppSizing.buttonStandard,
      onTap: () {},
      child: Icon(
        Icons.add,
        size: AppSizing.iconStandard,
        color: Theme.of(context).colorScheme.onSurface,
      ),
    ),
  );
}
