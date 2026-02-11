import 'package:fpdart/fpdart.dart';

import 'package:flutter_demos/core/error/failures.dart';
import 'package:flutter_demos/demos/bottom_sheet_demo/domain/entities/bottom_sheet_item.dart';

/// Contract for fetching items to display in the bottom sheet list.
///
/// Implemented in the data layer; consumed by use cases.
abstract class BottomSheetRepository {
  Future<Either<Failure, List<BottomSheetItem>>> getItems();
}
