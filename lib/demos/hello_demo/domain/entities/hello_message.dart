import 'package:equatable/equatable.dart';

/// Value object carrying the greeting text for the hello demo.
class HelloMessage extends Equatable {
  final String message;

  const HelloMessage({required this.message});

  @override
  List<Object?> get props => [message];
}
