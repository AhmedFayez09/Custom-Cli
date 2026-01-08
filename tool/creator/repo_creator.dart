import 'dart:io';

import '../templates/app_templates.dart';

class RepoCreator {
  static void createRepo(String repoName, {String? featurePath}) {
    final path = featurePath ?? "lib/shared/screens";

    final fileName = "${repoName}_repo.dart";
    final filePath = "$path/$fileName";
    final file = File(filePath);

    if (file.existsSync()) {
      print("⚠️ Repo already exists: $fileName");
      return;
    }

    file
      ..createSync(recursive: true)
      ..writeAsStringSync(AppTemplates.repoTemplate(repoName));

    print("🟢 Repo created: $filePath");
  }

  static void createRepoImpl(String repoName, {String? featurePath}) {
    final path = featurePath ?? "lib/shared/screens";

    // Repo Impl
    final fileNameRepoImpl = "${repoName}_repo_impl.dart";
    final filePathRepoImpl = "$path/$fileNameRepoImpl";
    final fileRepoImpl = File(filePathRepoImpl);

    if (fileRepoImpl.existsSync()) {
      print("⚠️ Repo already exists: $fileNameRepoImpl");
      return;
    }
    fileRepoImpl
      ..createSync(recursive: true)
      ..writeAsStringSync(AppTemplates.repoImplTemplate(repoName));
    print("🟢 Repo Impl created: $filePathRepoImpl");
  }
}
