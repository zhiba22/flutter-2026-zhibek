import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:users_api11/features/users/user.dart';

const _raw = r'''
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
    "geo": {"lat": "-37.3159", "lng": "81.1496"}
  },
  "phone": "1-770-736-8031 x56442",
  "website": "hildegard.org",
  "company": {
    "name": "Romaguera-Crona",
    "catchPhrase": "Multi-layered client-server neural-net",
    "bs": "harness real-time e-markets"
  }
}
''';

void main() {
  final json = jsonDecode(_raw) as Map<String, dynamic>;

  group('User.fromJson', () {
    test('parses the real JSON of user 1', () {
      final user = User.fromJson(json);

      expect(user.name, 'Leanne Graham');
      expect(user.address.city, 'Gwenborough');
      expect(user.address.geo.lat, isA<double>());
      expect(user.address.geo.lat, -37.3159);
    });

    test('an id that is a string throws a TypeError', () {
      final bad = {...json, 'id': '1'};

      expect(() => User.fromJson(bad), throwsA(isA<TypeError>()));
    });
  });
}
