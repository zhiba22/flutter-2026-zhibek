import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../settings/settings_model.dart';
import 'users_model.dart';
import 'widgets/empty_users_view.dart';
import 'widgets/loading_view.dart';
import 'widgets/new_user_button.dart';
import 'widgets/offline_banner.dart';
import 'widgets/user_list.dart';
import 'widgets/users_app_bar.dart';
import 'widgets/users_error_view.dart';

class UsersScreen extends StatelessWidget {
  const UsersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final m = context.watch<UsersModel>();
    final city = context.watch<SettingsModel>().city;
    final shown = city == null
        ? m.items
        : [
            for (final u in m.items)
              if (u.address.city == city) u,
          ];

    final error = m.error;
    final Widget body;
    if (m.loading) {
      body = const LoadingView();
    } else if (error != null) {
      body = UsersErrorView(error: error, onRetry: m.load);
    } else if (shown.isEmpty) {
      body = EmptyUsersView(filtered: city != null);
    } else {
      body = Column(
        children: [
          if (m.fromCache) OfflineBanner(onRetry: m.load),
          Expanded(child: UserList(shown)),
        ],
      );
    }

    return Scaffold(
      appBar: const UsersAppBar(),
      body: body,
      floatingActionButton: const NewUserButton(),
    );
  }
}
