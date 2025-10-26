import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  final String message;
  final String? code;

  const Failure(this.message, {this.code});

  @override
  List<Object?> get props => [message, code];
}

/// Represents a failure specifically related to authentication operations.
class AuthFailure extends Failure {
  const AuthFailure(String message, {String? code}) : super(message, code: code);
}

/// Represents a network-related failure.
class NetworkFailure extends Failure {
  const NetworkFailure(String message) : super(message);
}

/// Represents a server-side error.
class ServerFailure extends Failure {
  const ServerFailure(String message, {String? code}) : super(message, code: code);
}

/// Represents a local data storage failure.
class CacheFailure extends Failure {
  const CacheFailure(String message) : super(message);
}
