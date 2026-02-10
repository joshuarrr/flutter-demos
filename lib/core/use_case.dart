import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';

import 'package:flutter_demos/core/error/failures.dart';

/// Contract for all use cases.
///
/// Each use case encapsulates a single piece of business logic and returns
/// [Either<Failure, Type>] for explicit error handling.
abstract class UseCase<Type, Params> {
  Future<Either<Failure, Type>> call(Params params);
}

/// Placeholder for use cases that require no parameters.
class NoParams extends Equatable {
  const NoParams();

  @override
  List<Object?> get props => [];
}
