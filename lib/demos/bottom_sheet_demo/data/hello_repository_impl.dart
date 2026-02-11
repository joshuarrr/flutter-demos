import 'package:fpdart/fpdart.dart';

import 'package:flutter_demos/core/error/failures.dart';
import 'package:flutter_demos/demos/bottom_sheet_demo/domain/entities/hello_message.dart';
import 'package:flutter_demos/demos/bottom_sheet_demo/domain/repositories/hello_repository.dart';

/// In-memory implementation of [HelloRepository].
///
/// Returns a static greeting. Replace with a remote / cached data source
/// when the demo evolves.
class HelloRepositoryImpl implements HelloRepository {
  @override
  Future<Either<Failure, HelloMessage>> getMessage() async {
    return Either.of(
      const HelloMessage(message: 'Hello from Clean Architecture!'),
    );
  }
}
