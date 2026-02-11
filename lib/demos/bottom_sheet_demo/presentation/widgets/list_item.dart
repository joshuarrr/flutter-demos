import 'package:flutter/material.dart';

/// A single list row: leading circle badge, title, subtitle.
///
/// Uses [Theme] for text and [ColorScheme.primary] / [ColorScheme.onPrimary]
/// for the leading avatar. Reusable in any list context.
class ListItem extends StatelessWidget {
  /// Label shown inside the leading circle (e.g. index or short text).
  final String leadingLabel;

  final String title;

  final String subtitle;

  const ListItem({
    super.key,
    required this.leadingLabel,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ListTile(
      leading: CircleAvatar(
        backgroundColor: theme.colorScheme.primary,
        child: Text(
          leadingLabel,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onPrimary,
          ),
        ),
      ),
      title: Text(title),
      subtitle: Text(subtitle),
    );
  }
}
