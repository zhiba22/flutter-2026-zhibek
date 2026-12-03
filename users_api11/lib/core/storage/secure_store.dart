import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStore {
  final _storage = const FlutterSecureStorage();
  static const _key = 'token';

  Future<void> saveToken(String token) =>
      _storage.write(key: _key, value: token);

  Future<String?> readToken() async {
    try {
      return await _storage.read(key: _key);
    } on PlatformException {
      return null; //signed out, crash emes
    }
  }

  Future<void> clear() => _storage.delete(key: _key);
}
