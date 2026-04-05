import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  final String message;
  final String? code;

  const Failure(this.message, {this.code});

  @override
  List<Object?> get props => [message, code];

  @override
  String toString() => message;
}

// General Failures
class ServerFailure extends Failure {
  const ServerFailure(String message, {String? code}) : super(message, code: code);
}

class NetworkFailure extends Failure {
  const NetworkFailure(String message, {String? code}) : super(message, code: code);
}

class CacheFailure extends Failure {
  const CacheFailure(String message, {String? code}) : super(message, code: code);
}

class ValidationFailure extends Failure {
  final Map<String, List<String>>? fieldErrors;
  
  const ValidationFailure(
    String message, {
    String? code,
    this.fieldErrors,
  }) : super(message, code: code);

  @override
  List<Object?> get props => [message, code, fieldErrors];
}

class AuthenticationFailure extends Failure {
  const AuthenticationFailure(String message, {String? code}) : super(message, code: code);
}

class NotFoundFailure extends Failure {
  const NotFoundFailure(String message, {String? code}) : super(message, code: code);
}

class PermissionFailure extends Failure {
  const PermissionFailure(String message, {String? code}) : super(message, code: code);
}

class TimeoutFailure extends Failure {
  const TimeoutFailure(String message, {String? code}) : super(message, code: code);
}

class UnknownFailure extends Failure {
  const UnknownFailure(String message, {String? code}) : super(message, code: code);
}

// Extension to convert exceptions to failures
extension FailureExtension on Failure {
  String get userFriendlyMessage {
    switch (runtimeType) {
      case ServerFailure:
        return 'Something went wrong on our end. Please try again later.';
      case NetworkFailure:
        return 'Please check your internet connection and try again.';
      case CacheFailure:
        return 'Unable to save data locally. Please try again.';
      case ValidationFailure:
        return message;
      case AuthenticationFailure:
        return 'Your session has expired. Please log in again.';
      case NotFoundFailure:
        return 'The requested resource was not found.';
      case PermissionFailure:
        return 'You don\'t have permission to perform this action.';
      case TimeoutFailure:
        return 'The request took too long. Please try again.';
      default:
        return 'An unexpected error occurred. Please try again.';
    }
  }
}
