import 'package:get_it/get_it.dart';

import 'package:flutter_demos/demos/bottom_sheet_demo/data/bottom_sheet_repository_impl.dart';
import 'package:flutter_demos/demos/bottom_sheet_demo/domain/repositories/bottom_sheet_repository.dart';
import 'package:flutter_demos/demos/bottom_sheet_demo/domain/use_cases/get_bottom_sheet_items.dart';
import 'package:flutter_demos/demos/bottom_sheet_demo/presentation/cubit/bottom_sheet_cubit.dart';

/// Global service locator.
final sl = GetIt.instance;

/// Registers all dependencies. Call once before [runApp].
void initDependencies() {
  _registerBottomSheetDemo();
}

// ---------------------------------------------------------------------------
// Bottom Sheet Demo
// ---------------------------------------------------------------------------

void _registerBottomSheetDemo() {
  sl.registerLazySingleton<BottomSheetRepository>(
    () => BottomSheetRepositoryImpl(),
  );
  sl.registerLazySingleton(() => GetBottomSheetItems(sl()));
  sl.registerFactory(() => BottomSheetCubit(getBottomSheetItems: sl()));
}
