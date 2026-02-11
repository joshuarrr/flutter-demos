import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:flutter_demos/core/constants/spacing.dart';
import 'package:flutter_demos/shell/demo_registry.dart';

/// A single card in the demo list representing one [DemoDescriptor].
class DemoTile extends StatelessWidget {
  final DemoDescriptor descriptor;

  const DemoTile({super.key, required this.descriptor});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      color: descriptor.tileColor,
      child: ListTile(
        leading: Icon(
          descriptor.icon,
          color: theme.colorScheme.primary,
        ),
        title: Text(
          descriptor.title,
          style: theme.textTheme.titleLarge,
        ),
        subtitle: Text(
          descriptor.description,
          style: theme.textTheme.bodySmall,
        ),
        trailing: Icon(
          Icons.chevron_right,
          color: theme.colorScheme.onSurface,
        ),
        onTap: () => context.push(descriptor.routePath),
      ),
    );
  }
}
