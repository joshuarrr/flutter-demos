import 'package:flutter/material.dart';

import 'package:flutter_demos/core/constants/spacing.dart';
import 'package:flutter_demos/shell/demo_registry.dart';
import 'package:flutter_demos/shell/presentation/widgets/demo_tile.dart';

/// Root screen that displays all available demos from [allDemos].
class DemoListPage extends StatelessWidget {
  const DemoListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final demos = allDemos;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Demos'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(AppSpacing.md),
        itemCount: demos.length,
        itemBuilder: (context, index) => DemoTile(
          descriptor: demos[index],
        ),
      ),
    );
  }
}
