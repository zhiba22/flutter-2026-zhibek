import 'dart:async';

import 'package:flutter/material.dart';

import 'api/countdown.dart';

class CountdownScreen extends StatefulWidget {
  const CountdownScreen({super.key});

  @override
  State<CountdownScreen> createState() => _CountdownScreenState();
}

class _CountdownScreenState extends State<CountdownScreen> {
  // Version A
  late final Stream<int> _stream = countdown(10);

  // Version B
  int _left = 10;
  late StreamSubscription<int> _sub;

  bool _showB = false;

  @override
  void initState() {
    super.initState();
    _sub = countdown(10).listen((i) => setState(() => _left = i));
  }

  @override
  void dispose() {
    unawaited(_sub.cancel());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final big = Theme.of(context).textTheme.displayLarge;

    return Scaffold(
      appBar: AppBar(title: const Text('Countdown')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: SegmentedButton<bool>(
              segments: const [
                ButtonSegment(value: false, label: Text('A: StreamBuilder')),
                ButtonSegment(value: true, label: Text('B: listen')),
              ],
              selected: {_showB},
              onSelectionChanged: (selection) {
                setState(() => _showB = selection.first);
              },
            ),
          ),
          Expanded(
            child: IndexedStack(
              index: _showB ? 1 : 0,
              children: [
                Center(
                  child: StreamBuilder<int>(
                    stream: _stream,
                    builder: (context, snapshot) {
                      return Text('${snapshot.data ?? 10}', style: big);
                    },
                  ),
                ),
                Center(child: Text('$_left', style: big)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
