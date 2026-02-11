import 'package:fpdart/fpdart.dart';

import 'package:flutter_demos/core/error/failures.dart';
import 'package:flutter_demos/demos/bottom_sheet_demo/domain/entities/hello_message.dart';

/// Contract for fetching a [HelloMessage].
///
/// Implemented in the data layer; consumed by use cases.
abstract class HelloRepository {
  Future<Either<Failure, HelloMessage>> getMessage();
}
