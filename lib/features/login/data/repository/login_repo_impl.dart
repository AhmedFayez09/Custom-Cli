import 'package:custom_cli/core/helpers/cache/cache_helper.dart';
import 'package:custom_cli/features/login/data/data_source/login_data_source.dart';
import 'package:custom_cli/features/login/data/repository/login_repo.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: LoginRepo)
class LoginRepoImpl implements LoginRepo {
  final LoginDataSource remoteDataSource;
  final CacheHelper cacheHelper;

  LoginRepoImpl({
    required this.remoteDataSource,
    required this.cacheHelper,
  });
}
