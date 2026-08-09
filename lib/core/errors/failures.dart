/// Custom domain failures to represent clean-architecture error conditions.
///
/// Source: docs/development/DEVELOPMENT_RULES.md
abstract class Failure implements Exception {
  final String message;

  const Failure(this.message);

  @override
  String toString() => '$runtimeType: $message';
}

class DatabaseFailure extends Failure {
  const DatabaseFailure(super.message);
}

class ValidationFailure extends Failure {
  const ValidationFailure(super.message);
}

class TaskNotFoundFailure extends Failure {
  const TaskNotFoundFailure(super.message);
}

class NotificationFailure extends Failure {
  const NotificationFailure(super.message);
}
