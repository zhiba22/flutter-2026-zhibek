import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:users_api11/core/api/api_client.dart';
import 'package:users_api11/core/api/api_exception.dart';
import 'package:users_api11/core/storage/secure_store.dart';
import 'package:users_api11/features/users/user_repository.dart';
import 'package:users_api11/features/users/users_cache.dart';

// No token and no secure storage: a unit test never touches the platform.
class _NoTokenStore extends SecureStore {
  @override
  Future<String?> readToken() async => null;
}

HttpUserRepository _repoWith(MockClient client) {
  return HttpUserRepository(
    ApiClient(_NoTokenStore(), client: client),
    UsersCache(),
  );
}

void main() {
  group('HttpUserRepository status mapping', () {
    test('404 becomes NotFoundException', () async {
      final repo = _repoWith(
        MockClient((_) async => http.Response('{"error":"gone"}', 404)),
      );

      await expectLater(repo.getById(99), throwsA(isA<NotFoundException>()));
    });

    test('500 becomes ServerException', () async {
      final repo = _repoWith(
        MockClient((_) async => http.Response('oops', 500)),
      );

      await expectLater(repo.getById(1), throwsA(isA<ServerException>()));
    });

    test('SocketException becomes NoConnectionException', () async {
      final repo = _repoWith(
        MockClient((_) async {
          throw const SocketException('down');
        }),
      );

      await expectLater(
        repo.getById(1),
        throwsA(isA<NoConnectionException>()),
      );
    });
  });
}