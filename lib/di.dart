import 'package:get_it/get_it.dart';
import 'package:poke_api_arquitecture/feature/pokemon/data/datasources/pokemon_remote_data_source.dart';
import 'package:poke_api_arquitecture/feature/pokemon/data/datasources/pokemons_local_data_source.dart';
import 'package:poke_api_arquitecture/feature/pokemon/data/repositories/pokemon_repository_impl.dart';
import 'package:poke_api_arquitecture/feature/pokemon/domain/repository/pokemon_repository.dart';
import 'package:poke_api_arquitecture/feature/pokemon/domain/use_case/capture_pokemon_use_case.dart';
import 'package:poke_api_arquitecture/feature/pokemon/domain/use_case/get_all_pokemons_use_case.dart';
import 'package:poke_api_arquitecture/feature/pokemon/domain/use_case/search_pokemon_use_case.dart';
import 'package:poke_api_arquitecture/feature/pokemon/presentation/bloc/search_pokemon_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Bloc
  sl.registerFactory(() => SearchPokemonBloc(sl(), sl(), sl()));

  // Use cases
  sl.registerLazySingleton(() => CapturePokemonUseCase(repository: sl()));
  sl.registerLazySingleton(() => GetAllPokemonsUseCase(repository: sl()));
  sl.registerLazySingleton(() => SearchPokemonUseCase(repository: sl()));

  // Repository
  sl.registerLazySingleton<PokemonRepository>(
    () => PokemonRepositoryImpl(
      pokemonsLocalDataSource: sl(),
      pokemonRemoteDataSource: sl(),
    ),
  );

  // Data sources
  sl.registerLazySingleton<PokemonsLocalDataSource>(
    () => HivePokemonLocalDataSourceImpl(),
  );

  sl.registerLazySingleton<PokemonRemoteDataSource>(
    () => PokemonRemoteDataSourceImpl(),
  );
}
