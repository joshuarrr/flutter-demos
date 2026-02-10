import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import 'package:flutter_demos/shell/demo_registry.dart';
import 'package:flutter_demos/shell/presentation/widgets/demo_tile.dart';

@widgetbook.UseCase(name: 'Default', type: DemoTile)
Widget defaultDemoTile(BuildContext context) {
  return DemoTile(
    descriptor: DemoDescriptor(
      id: 'preview',
      title: context.knobs.string(
        label: 'Title',
        initialValue: 'Demo Title',
      ),
      description: context.knobs.string(
        label: 'Description',
        initialValue: 'A brief description of what this demo shows.',
      ),
      icon: Icons.widgets,
      routePath: '/preview',
    ),
  );
}
