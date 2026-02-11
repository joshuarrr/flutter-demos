// dart format width=80
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_import, prefer_relative_imports, directives_ordering

// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AppGenerator
// **************************************************************************

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:flutter_demos/core/widgets/drops_back_button_use_case.dart'
    as _flutter_demos_core_widgets_drops_back_button_use_case;
import 'package:flutter_demos/core/widgets/tertiary_circle_button_use_case.dart'
    as _flutter_demos_core_widgets_tertiary_circle_button_use_case;
import 'package:flutter_demos/demos/bottom_sheet_demo/presentation/widgets/items_bottom_sheet_use_case.dart'
    as _flutter_demos_demos_bottom_sheet_demo_presentation_widgets_items_bottom_sheet_use_case;
import 'package:flutter_demos/shell/presentation/widgets/demo_tile_use_case.dart'
    as _flutter_demos_shell_presentation_widgets_demo_tile_use_case;
import 'package:widgetbook/widgetbook.dart' as _widgetbook;

final directories = <_widgetbook.WidgetbookNode>[
  _widgetbook.WidgetbookFolder(
    name: 'core',
    children: [
      _widgetbook.WidgetbookFolder(
        name: 'widgets',
        children: [
          _widgetbook.WidgetbookComponent(
            name: 'DropsBackButton',
            useCases: [
              _widgetbook.WidgetbookUseCase(
                name: 'Default',
                builder: _flutter_demos_core_widgets_drops_back_button_use_case
                    .defaultDropsBackButton,
              ),
            ],
          ),
          _widgetbook.WidgetbookComponent(
            name: 'TertiaryCircleButton',
            useCases: [
              _widgetbook.WidgetbookUseCase(
                name: 'Default',
                builder:
                    _flutter_demos_core_widgets_tertiary_circle_button_use_case
                        .defaultTertiaryCircleButton,
              ),
              _widgetbook.WidgetbookUseCase(
                name: 'Large',
                builder:
                    _flutter_demos_core_widgets_tertiary_circle_button_use_case
                        .largeTertiaryCircleButton,
              ),
            ],
          ),
        ],
      ),
    ],
  ),
  _widgetbook.WidgetbookFolder(
    name: 'demos',
    children: [
      _widgetbook.WidgetbookFolder(
        name: 'bottom_sheet_demo',
        children: [
          _widgetbook.WidgetbookFolder(
            name: 'presentation',
            children: [
              _widgetbook.WidgetbookFolder(
                name: 'widgets',
                children: [
                  _widgetbook.WidgetbookComponent(
                    name: 'ItemsBottomSheet',
                    useCases: [
                      _widgetbook.WidgetbookUseCase(
                        name: 'Default',
                        builder:
                            _flutter_demos_demos_bottom_sheet_demo_presentation_widgets_items_bottom_sheet_use_case
                                .defaultItemsBottomSheet,
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    ],
  ),
  _widgetbook.WidgetbookFolder(
    name: 'shell',
    children: [
      _widgetbook.WidgetbookFolder(
        name: 'presentation',
        children: [
          _widgetbook.WidgetbookFolder(
            name: 'widgets',
            children: [
              _widgetbook.WidgetbookComponent(
                name: 'DemoTile',
                useCases: [
                  _widgetbook.WidgetbookUseCase(
                    name: 'Default',
                    builder:
                        _flutter_demos_shell_presentation_widgets_demo_tile_use_case
                            .defaultDemoTile,
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    ],
  ),
];
