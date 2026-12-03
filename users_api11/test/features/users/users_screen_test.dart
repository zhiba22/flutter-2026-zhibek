import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:users_api11/core/api/api_exception.dart';
import 'package:users_api11/features/settings/settings_model.dart';
import 'package:users_api11/features/users/user.dart';
import 'package:users_api11/features/users/user_repository.dart';
import 'package:users_api11/features/users/users_model.dart';
import 'package:users_api11/features/users/users_screen.dart';

// UsersScreen also reads SettingsModel (city filter); the prefs are never called.
class _FakePrefs implements SharedPreferencesAsync {
  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

// First load: no connection. Second load (Retry): stays loading, so the
// spinner is visible and the test does not depend on the clock.
class _FailThenWait implements UserRepository {
  final _second = Completer<UsersResult>();
  int _calls = 0;

  @override
  Future<UsersResult> getAll() {
    _calls++;
    if (_calls == 1) throw const NoConnectionException();
    return _second.future;
  }

  @override
  Future<User> getById(int id) => throw UnimplementedError();

  @override
  Future<User> create(User draft) => throw UnimplementedError();
}

void main() {
  testWidgets('shows the offline view and Retry', (tester) async {
    final model = UsersModel(_FailThenWait());
    await model.load();

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<UsersModel>.value(value: model),
          ChangeNotifierProvider<SettingsModel>.value(
            value: SettingsModel(_FakePrefs(), dark: false, city: null),
          ),
        ],
        child: const MaterialApp(home: UsersScreen()),
      ),
    );

    expect(find.text('No connection'), findsOneWidget);
    expect(find.text('Retry'), findsOneWidget);

    await tester.tap(find.text('Retry'));
    await tester.pump();

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });
}
