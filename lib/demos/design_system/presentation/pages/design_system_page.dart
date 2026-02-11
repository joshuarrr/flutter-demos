import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:storybook_flutter/storybook_flutter.dart';

import 'package:flutter_demos/core/constants/sizing.dart';
import 'package:flutter_demos/core/theme/app_theme.dart';
import 'package:flutter_demos/core/widgets/drops_back_button.dart';
import 'package:flutter_demos/core/widgets/tertiary_circle_button.dart';
import 'package:flutter_demos/demos/bottom_sheet_demo/domain/entities/bottom_sheet_item.dart';
import 'package:flutter_demos/demos/bottom_sheet_demo/presentation/widgets/items_bottom_sheet.dart';
import 'package:flutter_demos/demos/bottom_sheet_demo/presentation/widgets/items_list.dart';
import 'package:flutter_demos/demos/bottom_sheet_demo/presentation/widgets/list_item.dart';

/// In-app Storybook for the Drops design system.
///
/// Uses a custom [Storybook.wrapperBuilder] that applies [dropsLightTheme] /
/// [dropsDarkTheme] and [ThemeModePlugin]; otherwise uses built-in
/// [ContentsPlugin] and [KnobsPlugin].
class DesignSystemPage extends StatelessWidget {
  const DesignSystemPage({super.key});

  static Widget _dropsWrapper(BuildContext context, Widget? child) {
    final themeMode = context.watch<ThemeModeNotifier>().value;
    final router = GoRouter(
      initialLocation: '/',
      routes: [
        GoRoute(
          path: '/',
          builder: (context, _) => Scaffold(
            body: SafeArea(
              child: ClipRect(
                child: LayoutBuilder(
                  builder: (context, constraints) => Center(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        maxWidth: constraints.maxWidth,
                        maxHeight: constraints.maxHeight,
                      ),
                      child: child,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        GoRoute(
          path: '/preview',
          builder: (context, _) => const Scaffold(
            body: Center(child: Text('Preview')),
          ),
        ),
        GoRoute(
          path: '/:path',
          builder: (context, _) => const Scaffold(
            body: Center(child: Text('Preview')),
          ),
        ),
      ],
    );
    return MaterialApp.router(
      theme: dropsLightTheme(),
      darkTheme: dropsDarkTheme(),
      themeMode: themeMode,
      debugShowCheckedModeBanner: false,
      routerConfig: router,
    );
  }

  @override
  Widget build(BuildContext context) {
    return ClipRect(
      child: Storybook(
        initialLayout: Layout.compact,
        plugins: initializePlugins(enableDeviceFrame: false),
        wrapperBuilder: _dropsWrapper,
        stories: [
        Story(
          name: 'TertiaryCircleButton/Default',
          description: 'Small tertiary circle button with back icon.',
          builder: (context) => TertiaryCircleButton(
            onTap: () {},
            child: Icon(
              Icons.arrow_back_ios_new,
              size: AppSizing.iconSmall,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
        ),
        Story(
          name: 'TertiaryCircleButton/Large',
          description: 'Standard-size tertiary circle button with add icon.',
          builder: (context) => TertiaryCircleButton(
            size: AppSizing.buttonStandard,
            onTap: () {},
            child: Icon(
              Icons.add,
              size: AppSizing.iconStandard,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
        ),
        Story(
          name: 'DropsBackButton',
          description: 'Drops-style circular back button for AppBar.leading.',
          builder: (context) => const DropsBackButton(),
        ),
        Story(
          name: 'ListItem',
          description: 'Single list row: leading badge, title, subtitle.',
          builder: (context) => ListItem(
            leadingLabel: context.knobs.text(label: 'Leading', initial: '1'),
            title: context.knobs.text(label: 'Title', initial: 'Item 1'),
            subtitle: context.knobs.text(
              label: 'Subtitle',
              initial: 'Description for item 1',
            ),
          ),
        ),
        Story(
          name: 'ItemsList',
          description: 'List with header and list of ListItem rows.',
          builder: (context) {
            final count = context.knobs.sliderInt(
              label: 'Item count',
              initial: 5,
              min: 1,
              max: 30,
            );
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
              header: context.knobs.text(
                label: 'Header',
                initial: '5 Items',
              ),
              items: items,
            );
          },
        ),
        Story(
          name: 'ItemsBottomSheet',
          description: 'Bottom sheet wrapper (SafeArea + child).',
          builder: (context) {
            final count = context.knobs.sliderInt(
              label: 'Item count',
              initial: 5,
              min: 1,
              max: 30,
            );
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
            return ItemsBottomSheet(
              child: ItemsList(
                header: '5 Items',
                items: items,
              ),
            );
          },
        ),
      ],
    ),
    );
  }
}
