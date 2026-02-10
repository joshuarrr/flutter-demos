import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter_demos/app_bloc_observer.dart';
import 'package:flutter_demos/app_router.dart';
import 'package:flutter_demos/core/theme/app_theme.dart';
import 'package:flutter_demos/injection_container.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  initDependencies();
  Bloc.observer = AppBlocObserver();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Flutter Demos',
      theme: dropsLightTheme(),
      darkTheme: dropsDarkTheme(),
      themeMode: ThemeMode.dark,
      routerConfig: goRouter,
    );
  }
}
