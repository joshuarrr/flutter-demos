import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:flutter_demos/core/error/failures.dart';
import 'package:flutter_demos/demos/bottom_sheet_demo/domain/entities/bottom_sheet_item.dart';

part 'bottom_sheet_state.freezed.dart';

/// State union for the bottom sheet demo cubit.
@freezed
sealed class BottomSheetState with _$BottomSheetState {
  const factory BottomSheetState.initial() = BottomSheetInitial;
  const factory BottomSheetState.loading() = BottomSheetLoading;
  const factory BottomSheetState.loaded(List<BottomSheetItem> items) =
      BottomSheetLoaded;
  const factory BottomSheetState.error(Failure failure) = BottomSheetError;
}
