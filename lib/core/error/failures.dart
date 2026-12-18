/// Base application failure used by the domain and presentation layers.
abstract class Failure implements Exception {
  const Failure(this.message, {this.cause});

  final String message;
  final Object? cause;

  @override
  String toString() => '$runtimeType: $message';
}

/// Invalid user input or a broken domain invariant.
class ValidationFailure extends Failure {
  const ValidationFailure(super.message, {super.cause});
}

/// The station did not answer: no network, timeout, wrong address.
class NetworkFailure extends Failure {
  const NetworkFailure(super.message, {super.cause});
}

/// The station answered with an error or an unreadable body.
class ApiFailure extends Failure {
  const ApiFailure(super.message, {this.status, super.cause});

  /// HTTP status of the response; `null` for a malformed body.
  final int? status;
}
