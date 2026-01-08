import 'dart:io';

import '../templates/app_templates.dart';


class CubitCreator {
  static void createCubit(String screenName, {String? featurePath}) {
    final path = featurePath ?? "lib/shared/cubits";

    final fileName = "${screenName}_cubit.dart";
    final filePath = "$path/$fileName";

    final file = File(filePath);

    if (file.existsSync()) {
      print("⚠️ Cubit already exists: $fileName");
      return;
    }

    file
      ..createSync(recursive: true)
      ..writeAsStringSync(AppTemplates.cubitTemplate(screenName));

    print("🟢 Cubit created: $filePath");
  }
  static void createState(String screenName, {String? featurePath}) {
    final path = featurePath ?? "lib/shared/states";

    final fileName = "${screenName}_state.dart";
    final filePath = "$path/$fileName";

    final file = File(filePath);

    if (file.existsSync()) {
      print("⚠️ State already exists: $fileName");
      return;
    }

    file
      ..createSync(recursive: true)
      ..writeAsStringSync(AppTemplates.stateTemplate(screenName));

    print("🟢 State created: $filePath");
  }
}
