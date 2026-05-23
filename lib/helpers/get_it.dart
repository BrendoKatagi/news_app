import 'package:get_it/get_it.dart';
import 'package:news_app/data/datasources/news_remote_datasource.dart';
import 'package:news_app/data/repositories/news_repository_impl.dart';
import 'package:news_app/domain/repositories/news_repository.dart';
import 'package:news_app/helpers/network_helper.dart';
import 'package:news_app/ui/cubit/cubit/news_cubit_cubit.dart';

class DI {
  final getIt = GetIt.instance;

  void configureDependencies() {
    getIt.registerSingleton<NewsRemoteDatasource>(NewsRemoteDatasourceImpl(client: NetworkHelper()));
    getIt.registerFactory<NewsRepository>(() => NewsRepositoryImpl(remoteDatasource: getIt.get<NewsRemoteDatasource>()));
    getIt.registerFactory<NewsCubitCubit>(() => NewsCubitCubit(getIt.get<NewsRepository>()));
  }
}
