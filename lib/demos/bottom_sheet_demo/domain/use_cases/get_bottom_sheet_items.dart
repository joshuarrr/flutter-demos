import 'package:fpdart/fpdart.dart';

import 'package:flutter_demos/core/error/failures.dart';
import 'package:flutter_demos/core/use_case.dart';
import 'package:flutter_demos/demos/bottom_sheet_demo/domain/entities/bottom_sheet_item.dart';
import 'package:flutter_demos/demos/bottom_sheet_demo/domain/repositories/bottom_sheet_repository.dart';

/// Retrieves the list of items via [BottomSheetRepository].
class GetBottomSheetItems implements UseCase<List<BottomSheetItem>, NoParams> {
  final BottomSheetRepository repository;

  GetBottomSheetItems(this.repository);

  @override
  Future<Either<Failure, List<BottomSheetItem>>> call(NoParams params) {
    return repository.getItems();
  }
}
