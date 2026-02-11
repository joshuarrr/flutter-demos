import 'package:flutter/material.dart';

import 'package:flutter_demos/core/theme/brand_colors.dart';

/// Describes a single demo entry for the shell's demo list.
///
/// Adding a new demo = one new [DemoDescriptor] in [allDemos] and one
/// corresponding [GoRoute] in the router.
class DemoDescriptor {
  final String id;
  final String title;
  final String description;
  final IconData icon;
  final String routePath;
  final Color? tileColor;

  const DemoDescriptor({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.routePath,
    this.tileColor,
  });
}

/// Single source of truth for available demos.
List<DemoDescriptor> get allDemos => const [
      DemoDescriptor(
        id: 'dashbook_demo',
        title: 'Dashbook',
        description:
            'In-app widget catalog with Drops theme; Storybook-style stories and properties.',
        icon: Icons.auto_stories,
        routePath: '/demos/dashbook_demo',
      ),
      DemoDescriptor(
        id: 'design_system',
        title: 'storybook_flutter',
        description:
            'In-app component catalog for Drops widgets: buttons, tiles, bottom sheets.',
        icon: Icons.palette,
        routePath: '/demos/design_system',
        tileColor: DropsBrandColors.catalogTileBurgundy,
      ),
      DemoDescriptor(
        id: 'bottom_sheet_demo',
        title: 'Bottom Sheets',
        description:
            'Modal bottom sheets at various list sizes, including a full-height draggable sheet.',
        icon: Icons.drag_handle,
        routePath: '/demos/bottom_sheet_demo',
      ),
    ];
