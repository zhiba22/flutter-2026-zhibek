import 'package:flutter/material.dart';

class DevHostDialog extends StatefulWidget {
  const DevHostDialog({super.key, required this.initial, required this.onSave});

  final String initial;
  final ValueChanged<String?> onSave;

  @override
  State<DevHostDialog> createState() => _DevHostDialogState();
}

class _DevHostDialogState extends State<DevHostDialog> {
  late final TextEditingController _controller = TextEditingController(
    text: widget.initial,
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('API host'),
      content: TextField(
        controller: _controller,
        decoration: const InputDecoration(
          helperText:
              'Empty = the host of the build. Restart the app to apply.',
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () {
            final text = _controller.text.trim();
            widget.onSave(text.isEmpty ? null : text);
            Navigator.of(context).pop();
          },
          child: const Text('Save'),
        ),
      ],
    );
  }
}
