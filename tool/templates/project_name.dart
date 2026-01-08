import 'dart:io';

String getProjectName() {
  final pubspecFile = File('pubspec.yaml');

  if (!pubspecFile.existsSync()) {
    throw Exception('pubspec.yaml not found. Run CLI from project root.');
  }

  final lines = pubspecFile.readAsLinesSync();

  for (final line in lines) {
    if (line.startsWith('name:')) {
      return line.split(':').last.trim();
    }
  }

  throw Exception('Project name not found in pubspec.yaml');
}