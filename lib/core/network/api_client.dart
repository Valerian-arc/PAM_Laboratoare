import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../error/exceptions.dart';
import 'api_config.dart';

/// Thin wrapper over `package:http`: builds the URL, sends the request,
/// checks the status code and decodes the JSON body.
///
/// Throws [NetworkException], [ServerException] or [ParsingException].
class ApiClient {
  final http.Client _client;
  final String baseUrl;
  final Duration timeout;

  ApiClient({
    http.Client? client,
    this.baseUrl = ApiConfig.baseUrl,
    this.timeout = ApiConfig.timeout,
  }) : _client = client ?? http.Client();

  /// `GET {baseUrl}{path}` and returns the decoded JSON object.
  Future<Map<String, dynamic>> getJson(String path) async {
    final uri = Uri.parse('$baseUrl$path');
    final http.Response response;
    try {
      debugPrint('[API] GET $uri');
      response = await _client
          .get(uri, headers: const {'Accept': 'application/json'})
          .timeout(timeout);
      debugPrint('[API] ${response.statusCode} $uri');
    } on TimeoutException {
      throw const NetworkException('Request timed out', isTimeout: true);
    } on http.ClientException catch (e) {
      // Also covers SocketException (no internet, DNS) on mobile.
      // Not using dart:io keeps the client usable on Flutter Web too.
      throw NetworkException(e.message);
    }

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw ServerException(response.statusCode, body: response.body);
    }

    final Object? decoded;
    try {
      // utf8.decode keeps characters such as "’" intact.
      decoded = jsonDecode(utf8.decode(response.bodyBytes));
    } on FormatException catch (e) {
      throw ParsingException('Invalid JSON: ${e.message}');
    }
    if (decoded is! Map<String, dynamic>) {
      throw const ParsingException('Expected a JSON object at the root');
    }
    return decoded;
  }

  void close() => _client.close();
}
