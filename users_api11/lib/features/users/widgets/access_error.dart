import 'package:flutter/material.dart';

import 'status_message.dart';

class AccessError extends StatelessWidget {
  const AccessError({super.key});

  @override
  Widget build(BuildContext context) {
    return const StatusMessage(
      icon: Icons.block,
      text: 'The server refused this request.',
    );
  }
}
