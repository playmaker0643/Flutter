abstract class AppException implements Exception {
  final String message;
  final String? code;

  const AppException(this.message, {this.code});

  @override
  String toString() => message;
}

// Network Exceptions
class NetworkException extends AppException {
  const NetworkException(String message) : super(message, code: 'NETWORK_ERROR');
}

class TimeoutException extends AppException {
  const TimeoutException(String message) : super(message, code: 'TIMEOUT');
}

class RequestCancelledException extends AppException {
  const RequestCancelledException(String message) : super(message, code: 'REQUEST_CANCELLED');
}

// HTTP Exceptions
class BadRequestException extends AppException {
  const BadRequestException(String message) : super(message, code: 'BAD_REQUEST');
}

class UnauthorizedException extends AppException {
  const UnauthorizedException(String message) : super(message, code: 'UNAUTHORIZED');
}

class ForbiddenException extends AppException {
  const ForbiddenException(String message) : super(message, code: 'FORBIDDEN');
}

class NotFoundException extends AppException {
  const NotFoundException(String message) : super(message, code: 'NOT_FOUND');
}

class ConflictException extends AppException {
  const ConflictException(String message) : super(message, code: 'CONFLICT');
}

class ValidationException extends AppException {
  final Map<String, List<String>>? errors;
  
  const ValidationException(String message, {this.errors}) : super(message, code: 'VALIDATION_ERROR');
}

class ServerException extends AppException {
  const ServerException(String message) : super(message, code: 'SERVER_ERROR');
}

class UnknownException extends AppException {
  const UnknownException(String message) : super(message, code: 'UNKNOWN_ERROR');
}

// Cache Exceptions
class CacheException extends AppException {
  const CacheException(String message) : super(message, code: 'CACHE_ERROR');
}

// Database Exceptions
class DatabaseException extends AppException {
  const DatabaseException(String message) : super(message, code: 'DATABASE_ERROR');
}

// Authentication Exceptions
class AuthenticationException extends AppException {
  const AuthenticationException(String message) : super(message, code: 'AUTH_ERROR');
}

class TokenExpiredException extends AppException {
  const TokenExpiredException(String message) : super(message, code: 'TOKEN_EXPIRED');
}

// Business Logic Exceptions
class BusinessLogicException extends AppException {
  const BusinessLogicException(String message) : super(message, code: 'BUSINESS_LOGIC_ERROR');
}

// Not Implemented Exception
class NotImplementedException extends AppException {
  const NotImplementedException(String message) : super(message, code: 'NOT_IMPLEMENTED');
}
