import 'package:injectable/injectable.dart';

import '../config/app_config.dart';
import '../network/http_client.dart';

@module
abstract class RegisterModule {
  @lazySingleton
  AppConfig get config => AppConfig.defaultConfig;

  @lazySingleton
  HttpClient httpClient(AppConfig config) =>
      HttpClient(baseUrl: config.baseUrl);
}
