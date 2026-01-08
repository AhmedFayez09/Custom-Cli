import 'dart:io';
import 'creator/cubit_creator.dart';
import 'creator/data_source_creator.dart';
import 'creator/repo_creator.dart';
import 'creator/screen_creator.dart';
import 'templates/help.dart';
// dart tool/cli.dart make feature nearest_clinics

void main(List<String> args) {
  if (args.isEmpty) {
    printHelp();
    return;
  }
  final command = args[0];
  switch (command) {
    case "make":
      _handleMakeCommand(args);
      break;
    case "help":
    default:
      printHelp();
  }
}

// ----------------------------------------------------------------------
// MAKE COMMAND
// ----------------------------------------------------------------------
void _handleMakeCommand(List<String> args) {
  if (args.length < 3) {
    print("❌ Usage: Clinic make <type> <name>");
    return;
  }

  final type = args[1];
  final name = args[2];

  switch (type) {
    case "feature":
      _createFeature(name);
      break;

    case "screen":
      ScreenCreator.createScreen(name);
      break;

    default:
      print("❌ Unknown type: $type");
  }
}

// ----------------------------------------------------------------------
// FEATURE GENERATOR
// ----------------------------------------------------------------------
void _createFeature(String featureName) {
  final basePath = "lib/features/$featureName";

  final folders = [
    "$basePath/data/data_source",
    "$basePath/data/models",
    "$basePath/data/repository",
    "$basePath/presentation/cubit",
    "$basePath/presentation/screens",
    "$basePath/presentation/widgets",
  ];

  // Create folders
  for (final folder in folders) {
    final dir = Directory(folder);
    if (!dir.existsSync()) {
      dir.createSync(recursive: true);
      print("🟢 Folder: $folder");
    } else {
      print("⚠️ Exists: $folder");
    }
  }

  // Create default screen
  ScreenCreator.createScreen(
    featureName,
    featurePath: "$basePath/presentation/screens",
  );
  RepoCreator.createRepo(featureName, featurePath: "$basePath/data/repository");
  RepoCreator.createRepoImpl(featureName, featurePath: "$basePath/data/repository");
  DataSourceCreator.createDataSource(featureName, featurePath: "$basePath/data/data_source");
  CubitCreator.createCubit(featureName, featurePath: "$basePath/presentation/cubit");
  CubitCreator.createState(featureName, featurePath: "$basePath/presentation/cubit");
  print("\n🎉 Feature '$featureName' created successfully!");
}