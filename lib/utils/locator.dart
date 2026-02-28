import 'package:get_it/get_it.dart';
import 'package:laffyu_app/data/repo_impl/user_repo_impl.dart';
import 'package:laffyu_app/data/services/user_service.dart';

final di = GetIt.instance;

void setupDI() {
  di.registerLazySingleton(() => UserServic());
  di.registerLazySingleton(() => UserRepoImpl());
}
