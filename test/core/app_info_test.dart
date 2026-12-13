import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:guiago/core/app_info.dart';

void main() {
  test('AppInfo matches the version declared in pubspec.yaml', () {
    final String line = File('pubspec.yaml')
        .readAsLinesSync()
        .firstWhere((String l) => l.startsWith('version:'));
    final String declared = line.substring('version:'.length).trim();

    expect(declared, '${AppInfo.version}+${AppInfo.build}');
    expect(AppInfo.fullVersion, '${AppInfo.version} (${AppInfo.build})');
  });
}
