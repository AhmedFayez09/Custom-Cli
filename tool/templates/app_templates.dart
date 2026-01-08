// ----------------------------------------------------------------------
// TEMPLATES
// ----------------------------------------------------------------------

import 'project_name.dart';

class AppTemplates {
  static String projectName = getProjectName();
  static String screenTemplate(String name) {
    final className = _toClassName("${name}_screen");

    return """
import 'package:flutter/material.dart';

class $className extends StatelessWidget {
  const $className({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('$className'),
      ),
      body: const Center(
        child: Text('This is $className'),
      ),
    );
  }
}
""";
  }

  static String dataSourceTemplate(String name) {
    final className = _toClassName("${name}_data_source");

    return """
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';
part '${name}_data_source.g.dart';

@RestApi()
@injectable
abstract class $className {
  @factoryMethod
  factory $className(Dio dio) = _$className;
}
""";
  }

  static String repoImplTemplate(String name) {

    final className = _toClassName("${name}_repo_impl");
    final dataSourceClassName = _toClassName("${name}_data_source");
    final repoClassName = _toClassName("${name}_repo");

    return """
import 'package:$projectName/core/helpers/cache/cache_helper.dart';
import 'package:$projectName/features/$name/data/data_source/${name}_data_source.dart';
import 'package:$projectName/features/$name/data/repository/${name}_repo.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: $repoClassName)
class $className implements $repoClassName {
  final $dataSourceClassName remoteDataSource;
  final CacheHelper cacheHelper;

  $className({
    required this.remoteDataSource,
    required this.cacheHelper,
  });
}
""";
  }

  static String repoTemplate(String name) {
    final className = _toClassName("${name}_repo");
    return """
import 'package:flutter/material.dart';

abstract class $className  {
 
}
""";
  }

  static String cubitTemplate(String name) {
    final classNameCubit = _toClassName("${name}_cubit");
    final classNameState = _toClassName("${name}_state");
    final repoClassName = _toClassName("${name}_repo");
    return """
import 'package:$projectName/core/helpers/cache/cache_helper.dart';
import 'package:$projectName/features/$name/data/repository/${name}_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '${name}_state.dart';

@injectable
class $classNameCubit extends Cubit<$classNameState> {
  final $repoClassName repository;
  final CacheHelper cacheHelper;
  $classNameCubit(this.repository, this.cacheHelper)
    : super(const $classNameState.initial());

}
""";
  }

  static String stateTemplate(String name) {
    final classNameState = _toClassName("${name}_state");
    return """
import 'package:freezed_annotation/freezed_annotation.dart';
part '${name}_state.freezed.dart';

@freezed
class $classNameState with _\$$classNameState {
  const factory $classNameState.initial() = _Initial;
}
""";
  }

  static String _toClassName(String fileName) {
    final base = fileName.replaceAll(".dart", "");
    final parts = base.split("_");
    return parts.map((e) => e[0].toUpperCase() + e.substring(1)).join();
  }
}
