/// Low-level exceptions thrown by the data sources (HTTP layer).
/// They never reach the UI: the repository turns them into `Failure`s.
class ServerException implements Exception {
  final int statusCode;
  final String? body;

  const ServerException(this.statusCode, {this.body});

  @override
  String toString() => 'ServerException($statusCode)';
}

/// No connection, DNS error, socket closed, timeout…
class NetworkException implements Exception {
  final String message;
  final bool isTimeout;

  const NetworkException(this.message, {this.isTimeout = false});

  @override
  String toString() => 'NetworkException: $message';
}

/// The response body is not the JSON we expect.
class ParsingException implements Exception {
  final String message;

  const ParsingException(this.message);

  @override
  String toString() => 'ParsingException: $message';
}
