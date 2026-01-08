import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';
part 'login_data_source.g.dart';

@RestApi()
@injectable
abstract class LoginDataSource {
  @factoryMethod
  factory LoginDataSource(Dio dio) = _LoginDataSource;
}
