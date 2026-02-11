import 'package:fpdart/fpdart.dart';

import 'package:flutter_demos/core/error/failures.dart';
import 'package:flutter_demos/demos/bottom_sheet_demo/domain/entities/bottom_sheet_item.dart';
import 'package:flutter_demos/demos/bottom_sheet_demo/domain/repositories/bottom_sheet_repository.dart';

/// Maximum number of items the demo can display (matches page preset options).
const int kBottomSheetDemoMaxItemCount = 30;

/// In-memory implementation of [BottomSheetRepository].
///
/// Returns a fixed list of [BottomSheetItem]s. Replace with a remote or
/// cached data source when the demo evolves.
class BottomSheetRepositoryImpl implements BottomSheetRepository {
  @override
  Future<Either<Failure, List<BottomSheetItem>>> getItems() async {
    final items = List<BottomSheetItem>.generate(
      kBottomSheetDemoMaxItemCount,
      (index) {
        final n = index + 1;
        return BottomSheetItem(
          title: 'Item $n',
          subtitle: 'Description for item $n',
        );
      },
    );
    return Either.of(items);
  }
}
