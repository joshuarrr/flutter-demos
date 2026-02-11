import 'package:go_router/go_router.dart';

import 'package:flutter_demos/core/navigation/wide_back_page.dart';
import 'package:flutter_demos/demos/dashbook_demo/presentation/pages/dashbook_demo_page.dart';
import 'package:flutter_demos/demos/design_system/presentation/pages/design_system_page.dart';
import 'package:flutter_demos/demos/bottom_sheet_demo/presentation/pages/bottom_sheet_page.dart';
import 'package:flutter_demos/shell/presentation/pages/demo_list_page.dart';

/// Application-level router.
///
/// Each demo gets one [GoRoute] whose path matches its [DemoDescriptor.routePath].
/// Demo routes use [WideBackPage] for a wider interactive swipe-to-go-back area.
final goRouter = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const DemoListPage(),
    ),
    GoRoute(
      path: '/demos/dashbook_demo',
      pageBuilder: (context, state) => const WideBackPage(
        child: DashbookDemoPage(),
      ),
    ),
    GoRoute(
      path: '/demos/design_system',
      pageBuilder: (context, state) => const WideBackPage(
        child: DesignSystemPage(),
      ),
    ),
    GoRoute(
      path: '/demos/bottom_sheet_demo',
      pageBuilder: (context, state) => const WideBackPage(
        child: BottomSheetPage(),
      ),
    ),
  ],
);
