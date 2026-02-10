import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';

/// Logs all bloc/cubit state changes and errors via [dart:developer.log].
class AppBlocObserver extends BlocObserver {
  @override
  void onChange(BlocBase<dynamic> bloc, Change<dynamic> change) {
    super.onChange(bloc, change);
    log(
      '${bloc.runtimeType} $change',
      name: 'BlocObserver',
    );
  }

  @override
  void onTransition(
    Bloc<dynamic, dynamic> bloc,
    Transition<dynamic, dynamic> transition,
  ) {
    super.onTransition(bloc, transition);
    log(
      '${bloc.runtimeType} $transition',
      name: 'BlocObserver',
    );
  }

  @override
  void onError(BlocBase<dynamic> bloc, Object error, StackTrace stackTrace) {
    super.onError(bloc, error, stackTrace);
    log(
      '${bloc.runtimeType} $error',
      name: 'BlocObserver',
      error: error,
      stackTrace: stackTrace,
    );
  }
}
