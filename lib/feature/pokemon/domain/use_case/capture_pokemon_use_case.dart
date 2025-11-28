import 'package:dartz/dartz.dart';
import 'package:poke_api_arquitecture/core/errror/failure.dart';
import 'package:poke_api_arquitecture/feature/pokemon/domain/entities/pokemon.dart';
import 'package:poke_api_arquitecture/feature/pokemon/domain/repository/pokemon_repository.dart';

class CapturePokemonUseCase {
  final PokemonRepository repository;

  CapturePokemonUseCase({required this.repository});

  Future<Either<Failure, bool>> call(Pokemon pokemon) {
    return repository.capturePokemon(pokemon);
  }
}
