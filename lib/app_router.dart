import 'package:go_router/go_router.dart';

import 'package:flutter_demos/demos/hello_demo/presentation/pages/hello_page.dart';
import 'package:flutter_demos/shell/presentation/pages/demo_list_page.dart';

/// Application-level router.
///
/// Each demo gets one [GoRoute] whose path matches its [DemoDescriptor.routePath].
final goRouter = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const DemoListPage(),
    ),
    GoRoute(
      path: '/demos/hello_demo',
      builder: (context, state) => const HelloPage(),
    ),
  ],
);
