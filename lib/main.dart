import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter_demos/app_bloc_observer.dart';
import 'package:flutter_demos/app_router.dart';
import 'package:flutter_demos/core/theme/app_theme.dart';
import 'package:flutter_demos/injection_container.dart';

void main() {
  runZonedGuarded(() {
    WidgetsFlutterBinding.ensureInitialized();
    initDependencies();
    Bloc.observer = AppBlocObserver();
    runApp(const MyApp());
  }, (error, stack) {
    if (error is PlatformException &&
        error.message?.contains('shared_preferences') == true) {
      // Dashbook uses SharedPreferences for bookmarks; channel can be unavailable
      // after hot restart on iOS. Full restart fixes it.
      debugPrint(
        'Dashbook preferences unavailable (e.g. after hot restart). Do a full restart if Dashbook stays loading.',
      );
      return;
    }
    FlutterError.presentError(
      FlutterErrorDetails(exception: error, stack: stack),
    );
  });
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
