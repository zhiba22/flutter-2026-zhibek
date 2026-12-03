import 'package:flutter/material.dart';

import '../new_user_screen.dart';

class NewUserButton extends StatelessWidget {
  const NewUserButton({super.key});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: () => Navigator.of(context).push(
        MaterialPageRoute<void>(builder: (_) => const NewUserScreen()),
      ),
      child: const Icon(Icons.person_add),
    );
  }
}