import 'package:flutter/material.dart';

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

  const DemoDescriptor({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.routePath,
  });
}

/// Single source of truth for available demos.
List<DemoDescriptor> get allDemos => const [
      DemoDescriptor(
        id: 'hello_demo',
        title: 'Bottom Sheets',
        description:
            'Modal bottom sheets at various list sizes, including a full-height draggable sheet.',
        icon: Icons.drag_handle,
        routePath: '/demos/hello_demo',
      ),
    ];
