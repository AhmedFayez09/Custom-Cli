import 'dart:io';

import '../templates/app_templates.dart';

class ScreenCreator {
  static void createScreen(String screenName, {String? featurePath}) {
    final path = featurePath ?? "lib/shared/screens";
    final fileName = "${screenName}_screen.dart";
    final filePath = "$path/$fileName";
    final file = File(filePath);
    if (file.existsSync()) {
      print("⚠️ Screen already exists: $fileName");
      return;
    }
    file
      ..createSync(recursive: true)
      ..writeAsStringSync(AppTemplates.screenTemplate(screenName));

    print("🟢 Screen created: $filePath");
  }
}
