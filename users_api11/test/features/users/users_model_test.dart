import 'package:flutter_test/flutter_test.dart';
import 'package:users_api11/core/api/api_exception.dart';
import 'package:users_api11/features/users/users_model.dart';

import '../../fakes/fake_user_repository.dart';

void main() {
  group('UsersModel.load', () {
    test('puts the users from the repository into items', () async {
      final model = UsersModel(FakeUserRepository());

      await model.load();

      expect(model.items.length, 2);
      expect(model.loading, isFalse);
      expect(model.error, isNull);
    });

    test('NoConnection sets error', () async {
      final model = UsersModel(FakeUserRepository(fail: true));

      await model.load();

      expect(model.error, isA<NoConnectionException>());
      expect(model.loading, isFalse);
    });
  });
}
