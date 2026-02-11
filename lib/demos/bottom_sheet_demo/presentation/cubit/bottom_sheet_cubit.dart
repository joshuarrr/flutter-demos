import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter_demos/core/use_case.dart';
import 'package:flutter_demos/demos/bottom_sheet_demo/domain/use_cases/get_bottom_sheet_items.dart';
import 'package:flutter_demos/demos/bottom_sheet_demo/presentation/cubit/bottom_sheet_state.dart';

/// Cubit that loads items via [GetBottomSheetItems].
///
/// Call [loadItems] once from the UI to trigger the fetch.
class BottomSheetCubit extends Cubit<BottomSheetState> {
  final GetBottomSheetItems _getBottomSheetItems;

  BottomSheetCubit({required GetBottomSheetItems getBottomSheetItems})
      : _getBottomSheetItems = getBottomSheetItems,
        super(const BottomSheetState.initial());

  /// Fetches items. Emits loading → loaded | error.
  Future<void> loadItems() async {
    emit(const BottomSheetState.loading());

    final result = await _getBottomSheetItems(const NoParams());

    result.match(
      (failure) => emit(BottomSheetState.error(failure)),
      (items) => emit(BottomSheetState.loaded(items)),
    );
  }
}
