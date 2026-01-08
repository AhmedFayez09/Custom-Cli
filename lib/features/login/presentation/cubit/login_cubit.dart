import 'package:custom_cli/core/helpers/cache/cache_helper.dart';
import 'package:custom_cli/features/login/data/repository/login_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'login_state.dart';

@injectable
class LoginCubit extends Cubit<LoginState> {
  final LoginRepo repository;
  final CacheHelper cacheHelper;
  LoginCubit(this.repository, this.cacheHelper)
    : super(const LoginState.initial());

}
