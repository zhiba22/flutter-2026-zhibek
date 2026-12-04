import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../../core/env.dart';

class AboutScreen extends StatefulWidget {
  const AboutScreen({super.key});

  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen> {
  final Future<PackageInfo> _info = PackageInfo.fromPlatform();

  static const _mode = kReleaseMode
      ? 'release'
      : kProfileMode
          ? 'profile'
          : 'debug';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: FutureBuilder<PackageInfo>(
        future: _info,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(child: Text('Cannot read the build info'));
          }
          final info = snapshot.data;
          if (info == null) {
            return const Center(child: CircularProgressIndicator());
          }
          return ListView(
            children: [
              ListTile(
                leading: const Icon(Icons.numbers),
                title: Text('Version ${info.version} (${info.buildNumber})'),
              ),
              ListTile(
                leading: const Icon(Icons.build),
                title: Text('$_mode · ${Env.name} · ${Env.host}'),
              ),
              ListTile(
                leading: const Icon(Icons.description_outlined),
                title: const Text('Licences'),
                onTap: () => showLicensePage(context: context),
              ),
            ],
          );
        },
      ),
    );
  }
}