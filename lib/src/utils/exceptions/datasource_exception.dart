/// Base exception for all datasource-related errors
class DatasourceException implements Exception {
  /// Error message
  final String message;

  /// Original error that caused this exception
  final Object? originalError;

  /// Stack trace from the original error
  final StackTrace? stackTrace;

  /// Error code for categorization
  final String? code;

  /// Creates a new [DatasourceException]
  const DatasourceException({
    required this.message,
    this.originalError,
    this.stackTrace,
    this.code,
  });

  @override
  String toString() {
    final buffer = StringBuffer('DatasourceException: $message');
    if (code != null) {
      buffer.write(' (code: $code)');
    }
    if (originalError != null) {
      buffer.write('\nCaused by: $originalError');
    }
    return buffer.toString();
  }
}

/// Exception thrown when an entity is not found
class EntityNotFoundException extends DatasourceException {
  /// The ID that was searched for
  final String entityId;

  /// Creates a new [EntityNotFoundException]
  const EntityNotFoundException({
    required this.entityId,
    super.originalError,
    super.stackTrace,
  }) : super(
          message: 'Entity not found',
          code: 'ENTITY_NOT_FOUND',
        );
}

/// Exception thrown when a duplicate entity is detected
class DuplicateEntityException extends DatasourceException {
  /// The field that has the duplicate value
  final String field;

  /// The duplicate value
  final dynamic value;

  /// Creates a new [DuplicateEntityException]
  const DuplicateEntityException({
    required this.field,
    required this.value,
    super.originalError,
    super.stackTrace,
  }) : super(
          message: 'Duplicate entity detected for field: $field',
          code: 'DUPLICATE_ENTITY',
        );
}

/// Exception thrown when validation fails
class ValidationException extends DatasourceException {
  /// Validation errors by field
  final Map<String, String> errors;

  /// Creates a new [ValidationException]
  const ValidationException({
    required this.errors,
    super.originalError,
    super.stackTrace,
  }) : super(
          message: 'Validation failed',
          code: 'VALIDATION_ERROR',
        );
}

/// Exception thrown when connection to datasource fails
class ConnectionException extends DatasourceException {
  /// Creates a new [ConnectionException]
  const ConnectionException({
    required super.message,
    super.originalError,
    super.stackTrace,
  }) : super(code: 'CONNECTION_ERROR');
}

/// Exception thrown when authentication fails
class AuthenticationException extends DatasourceException {
  /// Creates a new [AuthenticationException]
  const AuthenticationException({
    required super.message,
    super.originalError,
    super.stackTrace,
  }) : super(code: 'AUTHENTICATION_ERROR');
}

/// Exception thrown when permission is denied
class PermissionDeniedException extends DatasourceException {
  /// Creates a new [PermissionDeniedException]
  const PermissionDeniedException({
    required super.message,
    super.originalError,
    super.stackTrace,
  }) : super(code: 'PERMISSION_DENIED');
}
