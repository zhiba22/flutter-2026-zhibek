import 'package:flutter/material.dart';

import 'status_message.dart';

class ServerError extends StatelessWidget {
  const ServerError(this.status, {super.key, required this.onRetry});

  final int status;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return StatusMessage(
      icon: Icons.cloud_off,
      text: 'The server is having a problem (error $status).',
      onRetry: onRetry,
    );
  }
}
