import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:poke_api_arquitecture/core/errror/failure.dart';
import 'package:poke_api_arquitecture/feature/pokemon/data/datasources/pokemon_remote_data_source.dart';
import 'package:poke_api_arquitecture/feature/pokemon/data/datasources/pokemons_local_data_source.dart';
import 'package:poke_api_arquitecture/feature/pokemon/domain/entities/pokemon.dart';
import 'package:poke_api_arquitecture/feature/pokemon/domain/repository/pokemon_repository.dart';

class PokemonRepositoryImpl implements PokemonRepository {
  final PokemonRemoteDataSource pokemonRemoteDataSource;
  final PokemonsLocalDataSource pokemonsLocalDataSource;

  PokemonRepositoryImpl({
    required this.pokemonRemoteDataSource,
    required this.pokemonsLocalDataSource,
  });

  @override
  Future<Either<Failure, bool>> capturePokemon(Pokemon pokemon) async {
    try {
      final bool resp = await pokemonsLocalDataSource.capturePokemon(pokemon);
      return Right(resp);
    } on LocalFailure {
      return Left(LocalFailure());
    }
  }

  @override
  Future<Either<Failure, List<Pokemon>>> getCapturedPokemons() async {
    try {
      final List<Pokemon> resp = await pokemonsLocalDataSource
          .getCapturedPokemons();
      return Right(resp);
    } on LocalFailure {
      return Left(LocalFailure());
    }
  }

  @override
  Future<Either<Failure, Pokemon>> getPokemon(int id) async {
    try {
      final Pokemon resp = await pokemonRemoteDataSource.getPokemon(id);
      return Right(resp);
    } on DioException {
      return Left(LocalFailure());
    }
  }
}
