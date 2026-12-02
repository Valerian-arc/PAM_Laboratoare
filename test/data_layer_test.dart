import 'dart:async';

import 'package:copiere_interfata_lab2/core/error/failures.dart';
import 'package:copiere_interfata_lab2/core/network/api_client.dart';
import 'package:copiere_interfata_lab2/data/datasources/learning_remote_data_source.dart';
import 'package:copiere_interfata_lab2/data/repositories/learning_repository_impl.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'fakes.dart';

/// Builds the real data layer on top of a fake HTTP client.
LearningRepositoryImpl repoWith(
  MockClientHandler handler, {
  Duration timeout = const Duration(seconds: 5),
}) {
  final api = ApiClient(client: MockClient(handler), timeout: timeout);
  return LearningRepositoryImpl(
    LearningRemoteDataSourceImpl(api, enrollDelay: Duration.zero),
  );
}

http.Response jsonResponse(String body, [int status = 200]) => http.Response(
  body,
  status,
  headers: {'content-type': 'application/json; charset=utf-8'},
);

void main() {
  test('calls the v4 endpoints and maps the JSON to entities', () async {
    final requested = <Uri>[];
    final repo = repoWith((request) async {
      requested.add(request.url);
      return switch (request.url.path) {
        '/lab2026/v4/feed' => jsonResponse(fixture('feed.json')),
        '/lab2026/v4/feed/details' => jsonResponse(fixture('details.json')),
        _ => http.Response('not found', 404),
      };
    });

    final home = await repo.getHomeFeed();
    final course = await repo.getCourseDetails();

    expect(requested.map((u) => u.toString()), [
      'https://test-api-jlbn.onrender.com/lab2026/v4/feed',
      'https://test-api-jlbn.onrender.com/lab2026/v4/feed/details',
    ]);
    expect(home.header.subtitle, 'Let’s start learning'); // UTF-8 kept
    expect(course.course.title, 'React Front To back');
  });

  test('HTTP 500 becomes a ServerFailure', () async {
    final repo = repoWith((_) async => http.Response('boom', 500));
    await expectLater(
      repo.getHomeFeed(),
      throwsA(
        isA<ServerFailure>().having((f) => f.statusCode, 'statusCode', 500),
      ),
    );
  });

  test('HTTP 404 becomes a ServerFailure with a clear message', () async {
    final repo = repoWith((_) async => http.Response('', 404));
    await expectLater(
      repo.getCourseDetails(),
      throwsA(
        isA<ServerFailure>().having(
          (f) => f.message,
          'message',
          contains('404'),
        ),
      ),
    );
  });

  test('invalid JSON becomes a ParsingFailure', () async {
    final repo = repoWith((_) async => jsonResponse('<html>oops</html>'));
    await expectLater(repo.getHomeFeed(), throwsA(isA<ParsingFailure>()));
  });

  test('a JSON array instead of an object becomes a ParsingFailure', () async {
    final repo = repoWith((_) async => jsonResponse('[1, 2]'));
    await expectLater(repo.getHomeFeed(), throwsA(isA<ParsingFailure>()));
  });

  test('no connection becomes a NetworkFailure', () async {
    final repo = repoWith(
      (_) async => throw http.ClientException('Failed host lookup'),
    );
    await expectLater(repo.getHomeFeed(), throwsA(isA<NetworkFailure>()));
  });

  test('a timeout becomes a NetworkFailure', () async {
    final repo = repoWith(
      (_) => Completer<http.Response>().future, // never answers
      timeout: const Duration(milliseconds: 10),
    );
    await expectLater(
      repo.getHomeFeed(),
      throwsA(
        isA<NetworkFailure>().having(
          (f) => f.message,
          'message',
          contains('too long'),
        ),
      ),
    );
  });
}
