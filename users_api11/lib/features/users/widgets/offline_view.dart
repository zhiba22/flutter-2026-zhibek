import 'package:flutter/material.dart';

import 'status_message.dart';

class OfflineView extends StatelessWidget {
  const OfflineView({super.key, required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return StatusMessage(
      icon: Icons.wifi_off,
      text: 'No connection',
      onRetry: onRetry,
    );
  }
}
