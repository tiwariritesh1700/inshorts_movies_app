import 'package:get_it/get_it.dart';
import '../../features/movies/data/repositiory/movie_repositiory_impl.dart';
import '../../features/movies/domain/usecase/movie_usecase.dart';
import '../../features/movies/presentation/bloc/movie_bloc.dart';
import '../network/network_manager.dart';
import '../hive/hive_manager.dart';
import '../../features/movies/data/endpoint/movie_endpoint.dart';
import '../../features/movies/domain/repositiory/movie_repository.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {
  final hiveManager = HiveManager();
  await hiveManager.init();
  sl.registerSingleton<HiveManager>(hiveManager);

  final networkManager = await NetworkManager.create();
  sl.registerSingleton<NetworkManager>(networkManager);

  sl.registerLazySingleton<MovieEndpoint>(
          () => MovieEndpoint(sl<NetworkManager>().dio));

  sl.registerLazySingleton<MovieRepository>(
          () => MovieRepositoryImpl(sl<MovieEndpoint>(),sl<HiveManager>()),);

  sl.registerLazySingleton<MovieUseCase>(
          () => MovieUseCase(sl<MovieRepository>()));

  // Bloc
  sl.registerFactory<MovieBloc>(() => MovieBloc(sl<MovieUseCase>()));
}
