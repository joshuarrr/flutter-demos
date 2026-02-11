import 'package:get_it/get_it.dart';

import 'package:flutter_demos/demos/bottom_sheet_demo/data/hello_repository_impl.dart';
import 'package:flutter_demos/demos/bottom_sheet_demo/domain/repositories/hello_repository.dart';
import 'package:flutter_demos/demos/bottom_sheet_demo/domain/use_cases/get_hello_message.dart';
import 'package:flutter_demos/demos/bottom_sheet_demo/presentation/cubit/hello_cubit.dart';

/// Global service locator.
final sl = GetIt.instance;

/// Registers all dependencies. Call once before [runApp].
void initDependencies() {
  _registerHelloDemo();
}

// ---------------------------------------------------------------------------
// Hello Demo
// ---------------------------------------------------------------------------

void _registerHelloDemo() {
  sl.registerLazySingleton<HelloRepository>(() => HelloRepositoryImpl());
  sl.registerLazySingleton(() => GetHelloMessage(sl()));
  sl.registerFactory(() => HelloCubit(getHelloMessage: sl()));
}
