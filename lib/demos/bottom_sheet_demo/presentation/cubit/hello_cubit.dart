import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter_demos/core/use_case.dart';
import 'package:flutter_demos/demos/bottom_sheet_demo/domain/use_cases/get_hello_message.dart';
import 'package:flutter_demos/demos/bottom_sheet_demo/presentation/cubit/hello_state.dart';

/// Cubit that loads a greeting via [GetHelloMessage].
///
/// Call [loadMessage] once from the UI to trigger the fetch.
class HelloCubit extends Cubit<HelloState> {
  final GetHelloMessage _getHelloMessage;

  HelloCubit({required GetHelloMessage getHelloMessage})
      : _getHelloMessage = getHelloMessage,
        super(const HelloState.initial());

  /// Fetches the hello message. Emits loading → success | error.
  Future<void> loadMessage() async {
    emit(const HelloState.loading());

    final result = await _getHelloMessage(const NoParams());

    result.match(
      (failure) => emit(HelloState.error(failure)),
      (message) => emit(HelloState.success(message)),
    );
  }
}
