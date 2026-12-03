import 'package:flutter/material.dart';

import 'status_message.dart';

class EmptyUsersView extends StatelessWidget {
  const EmptyUsersView({super.key, required this.filtered});

  final bool filtered;

  @override
  Widget build(BuildContext context) {
    return StatusMessage(
      icon: Icons.people_outline,
      text: filtered ? 'No users in this city' : 'No users yet',
    );
  }
}
