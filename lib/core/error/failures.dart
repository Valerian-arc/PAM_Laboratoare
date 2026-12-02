/// Errors as the domain and presentation layers see them.
///
/// The data layer catches the low-level exceptions (`ServerException`,
/// `NetworkException`, `ParsingException`) and converts them into one of
/// these, with a message that can be shown to the user directly.
sealed class Failure implements Exception {
  final String message;

  const Failure(this.message);

  @override
  String toString() => message;
}

/// No internet connection or the server did not answer in time.
class NetworkFailure extends Failure {
  const NetworkFailure([
    super.message =
        'No connection to the server.\nCheck your internet and try again.',
  ]);
}

/// The server answered with an error status (4xx / 5xx).
class ServerFailure extends Failure {
  final int? statusCode;

  const ServerFailure(super.message, {this.statusCode});
}

/// The server answered, but the JSON could not be read.
class ParsingFailure extends Failure {
  const ParsingFailure([
    super.message = 'The server sent data in an unexpected format.',
  ]);
}

/// Anything else that went wrong.
class UnexpectedFailure extends Failure {
  const UnexpectedFailure([super.message = 'Something went wrong.']);
}
