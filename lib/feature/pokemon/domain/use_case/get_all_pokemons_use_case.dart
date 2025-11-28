import 'package:dartz/dartz.dart';
import 'package:poke_api_arquitecture/core/errror/failure.dart';
import 'package:poke_api_arquitecture/feature/pokemon/domain/entities/pokemon.dart';
import 'package:poke_api_arquitecture/feature/pokemon/domain/repository/pokemon_repository.dart';

class GetAllPokemonsUseCase {
  final PokemonRepository repository;

  GetAllPokemonsUseCase({required this.repository});

  Future<Either<Failure, List<Pokemon>>> call() {
    return repository.getCapturedPokemons();
  }
}
