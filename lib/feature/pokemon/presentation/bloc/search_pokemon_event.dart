import 'package:poke_api_arquitecture/feature/pokemon/domain/entities/pokemon.dart';

sealed class SearchPokemonEvent {}

class OnSearchPokemon extends SearchPokemonEvent {}

class OnCapturePokemon extends SearchPokemonEvent {
  final Pokemon pokemon;

  OnCapturePokemon({required this.pokemon});
}

class OnGetCapturePokemons extends SearchPokemonEvent {
  OnGetCapturePokemons();
}
