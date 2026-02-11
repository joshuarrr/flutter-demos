import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:flutter_demos/core/error/failures.dart';
import 'package:flutter_demos/demos/bottom_sheet_demo/domain/entities/hello_message.dart';

part 'hello_state.freezed.dart';

/// State union for the hello demo cubit.
@freezed
sealed class HelloState with _$HelloState {
  const factory HelloState.initial() = HelloInitial;
  const factory HelloState.loading() = HelloLoading;
  const factory HelloState.success(HelloMessage message) = HelloSuccess;
  const factory HelloState.error(Failure failure) = HelloError;
}
