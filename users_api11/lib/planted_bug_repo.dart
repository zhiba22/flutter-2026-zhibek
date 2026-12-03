import 'dart:convert';

import 'package:users_api11/features/users/user.dart';
import 'package:users_api11/features/users/user_repository.dart';

// A repository that parses JSON itself. The first user has "lat" as a number.
class PlantedBugRepository implements UserRepository {
  static const json = r'''
[
  {
    "id": 1,
    "name": "Leanne Graham",
    "username": "Bret",
    "email": "Sincere@april.biz",
    "address": {
      "street": "Kulas Light",
      "suite": "Apt. 556",
      "city": "Gwenborough",
      "zipcode": "92998-3874",
      "geo": {"lat": -37.3159, "lng": "81.1496"}
    },
    "phone": "1-770-736-8031 x56442",
    "website": "hildegard.org",
    "company": {
      "name": "Romaguera-Crona",
      "catchPhrase": "Multi-layered client-server neural-net",
      "bs": "harness real-time e-markets"
    }
  }
]
''';

  @override
  Future<UsersResult> getAll() async {
    final list = jsonDecode(json) as List<dynamic>;
    return (
      items: [
        for (final item in list) User.fromJson(item as Map<String, dynamic>),
      ],
      fromCache: false,
    );
  }

  @override
  Future<User> getById(int id) => throw UnimplementedError();

  @override
  Future<User> create(User draft) => throw UnimplementedError();
}
