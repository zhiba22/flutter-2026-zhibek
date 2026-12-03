import 'package:flutter/material.dart';

import 'status_message.dart';

class GenericError extends StatelessWidget {
  const GenericError({super.key});

  @override
  Widget build(BuildContext context) {
    return const StatusMessage(
      icon: Icons.error_outline,
      text: 'The server sent data the app cannot read.',
    );
  }
}
