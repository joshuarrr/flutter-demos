import 'package:fpdart/fpdart.dart';

import 'package:flutter_demos/core/error/failures.dart';
import 'package:flutter_demos/core/use_case.dart';
import 'package:flutter_demos/demos/bottom_sheet_demo/domain/entities/hello_message.dart';
import 'package:flutter_demos/demos/bottom_sheet_demo/domain/repositories/hello_repository.dart';

/// Retrieves the hello greeting via [HelloRepository].
class GetHelloMessage implements UseCase<HelloMessage, NoParams> {
  final HelloRepository repository;

  GetHelloMessage(this.repository);

  @override
  Future<Either<Failure, HelloMessage>> call(NoParams params) {
    return repository.getMessage();
  }
}
