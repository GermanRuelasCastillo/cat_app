import 'package:cat_app/core/http/http.dart';
import 'package:cat_app/data/datasources/cat_breeds_remote_data_source.dart';
import 'package:cat_app/data/repositories/cat_breeds_repository_impl.dart';
import 'package:cat_app/domain/repositories/breeds_repository.dart';
import 'package:cat_app/domain/usecases/get_all_breeds.dart';
import 'package:cat_app/domain/usecases/search_breeds.dart';
import 'package:cat_app/presentation/blocs/CatBreeds/cat_breeds_bloc.dart';
import 'package:get_it/get_it.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Bloc
  sl.registerFactory(
    () => CatBreedsBloc(getAllBreeds: sl(), searchBreeds: sl()),
  );

  // Use cases
  sl.registerLazySingleton(() => GetAllBreeds(sl()));
  sl.registerLazySingleton(() => SearchBreeds(sl()));

  // Repository
  sl.registerLazySingleton<CatBreedsRepository>(
    () => CatBreedsRepositoryImpl(remoteDataSource: sl()),
  );

  // Data sources
  sl.registerLazySingleton<CatBreedsRemoteDataSource>(
    () => CatBreedsRemoteDataSourceImpl(httpClient: sl()),
  );

  //  Core
  sl.registerLazySingleton(() => HttpClient());
}
