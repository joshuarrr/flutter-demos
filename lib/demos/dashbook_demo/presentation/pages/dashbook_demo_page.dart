import 'package:dashbook/dashbook.dart';
import 'package:flutter/material.dart';

import 'package:flutter_demos/core/constants/spacing.dart';
import 'package:flutter_demos/core/constants/sizing.dart';
import 'package:flutter_demos/core/theme/app_theme.dart';
import 'package:flutter_demos/core/widgets/drops_back_button.dart';
import 'package:flutter_demos/core/widgets/tertiary_circle_button.dart';
import 'package:flutter_demos/demos/bottom_sheet_demo/domain/entities/bottom_sheet_item.dart';
import 'package:flutter_demos/demos/bottom_sheet_demo/presentation/widgets/items_bottom_sheet.dart';
import 'package:flutter_demos/demos/bottom_sheet_demo/presentation/widgets/items_list.dart';
import 'package:flutter_demos/demos/bottom_sheet_demo/presentation/widgets/list_item.dart';

/// Custom decorator: padding + card-style background. Shows off Dashbook's
/// [Decorator] API (custom layout/background per story).
class _PaddedCardDecorator extends Decorator {
  @override
  Widget decorate(Widget child) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Center(
        child: Container(
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: Colors.white12,
            borderRadius: BorderRadius.circular(8),
          ),
          child: child,
        ),
      ),
    );
  }
}

/// In-app Dashbook for the Drops design system.
///
/// Uses [Dashbook.dualTheme] with [dropsLightTheme] / [dropsDarkTheme].
/// Stories mirror the storybook_flutter catalog for comparison.
class DashbookDemoPage extends StatefulWidget {
  const DashbookDemoPage({super.key});

  @override
  State<DashbookDemoPage> createState() => _DashbookDemoPageState();
}

class _DashbookDemoPageState extends State<DashbookDemoPage> {
  late final Dashbook _dashbook;

  @override
  void initState() {
    super.initState();
    _dashbook = Dashbook.dualTheme(
      light: dropsLightTheme(),
      dark: dropsDarkTheme(),
      initWithLight: false,
      title: 'Drops',
      autoPinStoriesOnLargeScreen: true,
    );
    _addStories();
  }

  void _addStories() {
    _dashbook
        .storiesOf('TertiaryCircleButton')
        .decorator(CenterDecorator())
        .add('Default', (ctx) {
          return Builder(
            builder: (context) => TertiaryCircleButton(
              onTap: () {},
              child: Icon(
                Icons.arrow_back_ios_new,
                size: AppSizing.iconSmall,
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
          );
        })
        .add('Large', (ctx) {
          return Builder(
            builder: (context) => TertiaryCircleButton(
              size: AppSizing.buttonStandard,
              onTap: () {},
              child: Icon(
                Icons.add,
                size: AppSizing.iconStandard,
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
          );
        });

    _dashbook
        .storiesOf('DropsBackButton')
        .decorator(CenterDecorator())
        .add('default', (ctx) => const DropsBackButton());

    _dashbook
        .storiesOf('ListItem')
        .decorator(CenterDecorator())
        .add('default', (ctx) {
          return ListItem(
            leadingLabel: ctx.textProperty('Leading', '1'),
            title: ctx.textProperty('Title', 'Item 1'),
            subtitle: ctx.textProperty('Subtitle', 'Description for item 1'),
          );
        });

    _dashbook
        .storiesOf('ItemsList')
        .decorator(CenterDecorator())
        .add('default', (ctx) {
          final count =
              ctx.numberProperty('Item count', 5).round().clamp(1, 30);
          final items = List<BottomSheetItem>.generate(
            count,
            (i) {
              final n = i + 1;
              return BottomSheetItem(
                title: 'Item $n',
                subtitle: 'Description for item $n',
              );
            },
          );
          return ItemsList(
            header: ctx.textProperty('Header', '5 Items'),
            items: items,
          );
        });

    _dashbook
        .storiesOf('ItemsBottomSheet')
        .decorator(_PaddedCardDecorator())
        .add(
          'default',
          (ctx) {
            ctx.numberProperty('Item count', 5);
            return Builder(
              builder: (context) => FilledButton(
                onPressed: () {
                  final count =
                      (ctx.properties['Item count']?.getValue() as num?)
                              ?.toInt()
                              .clamp(1, 30) ??
                          5;
                  final header =
                      '$count ${count == 1 ? 'Item' : 'Items'}';
                  final items = List<BottomSheetItem>.generate(
                    count,
                    (i) {
                      final n = i + 1;
                      return BottomSheetItem(
                        title: 'Item $n',
                        subtitle: 'Description for item $n',
                      );
                    },
                  );
                  showModalBottomSheet<void>(
                    context: context,
                    showDragHandle: true,
                    builder: (_) => ItemsBottomSheet(
                      child: ItemsList(
                        header: header,
                        items: items,
                      ),
                    ),
                  );
                },
                child: const Text('Show bottom sheet'),
              ),
            );
          },
          info: '''
## Bottom sheet components

The bottom sheet is built from three widgets:

- **ListItem** — A single row: leading circle badge, title, subtitle. Use in any list.
- **ItemsList** — Optional header plus a scrollable list of `ListItem` rows. Takes `header`, `items` (list of [BottomSheetItem]), and optional `scrollController` (for `DraggableScrollableSheet`).
- **ItemsBottomSheet** — Wraps content in `SafeArea`. Use as the child of `showModalBottomSheet` (and optionally inside `DraggableScrollableSheet`).

**Usage:** Set **Item count** in the properties panel, then tap **Show bottom sheet** to open the drawer. Use the theme toggle in the toolbar to see light/dark.

This story uses a **custom decorator** (padding + card background) and the **See code** link below points to the source.
''',
          pinInfo: false,
          codeLink:
              'https://github.com/joshua/flutter-demos/blob/main/lib/demos/bottom_sheet_demo/presentation/widgets/items_bottom_sheet.dart',
        );
  }

  @override
  Widget build(BuildContext context) {
    return _dashbook;
  }
}
