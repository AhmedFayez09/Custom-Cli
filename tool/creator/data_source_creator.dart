import 'dart:io';

import '../templates/app_templates.dart';

class DataSourceCreator{

  static void createDataSource(String repoName, {String? featurePath}) {
    final path = featurePath ?? "lib/shared/screens";

    final fileName = "${repoName}_data_source.dart";
    final filePath = "$path/$fileName";

    final file = File(filePath);

    if (file.existsSync()) {
      print("⚠️ Screen already exists: $fileName");
      return;
    }

    file
      ..createSync(recursive: true)
      ..writeAsStringSync(AppTemplates.dataSourceTemplate(repoName));

    print("🟢 Screen created: $filePath");
  }

}