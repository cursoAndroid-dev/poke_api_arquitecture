import 'package:poke_api_arquitecture/core/utils/utils.dart' as utils;
import 'package:poke_api_arquitecture/feature/pokemon/domain/use_case/capture_pokemon_use_case.dart';
import 'package:poke_api_arquitecture/feature/pokemon/domain/use_case/get_all_pokemons_use_case.dart';
import 'package:poke_api_arquitecture/feature/pokemon/domain/use_case/search_pokemon_use_case.dart';
import 'package:poke_api_arquitecture/feature/pokemon/presentation/bloc/search_pokemon_event.dart';
import 'package:poke_api_arquitecture/feature/pokemon/presentation/bloc/search_pokemon_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SearchPokemonBloc extends Bloc<SearchPokemonEvent, SearchPokemonState> {
  final CapturePokemonUseCase _capturePokemonUseCase;
  final GetAllPokemonsUseCase _getAllPokemonsUseCase;
  final SearchPokemonUseCase _searchPokemonUseCase;

  SearchPokemonBloc(
    this._capturePokemonUseCase,
    this._getAllPokemonsUseCase,
    this._searchPokemonUseCase,
  ) : super(SearchPokemonInitial()) {
    on<OnSearchPokemon>((event, emit) async {
      emit(SearchPokemonLoading());

      final resp = await _searchPokemonUseCase(utils.randomPokemonId);

      resp.fold(
        (f) => emit(SearchPokemonFailure(failure: f)),
        (p) => emit(SearchPokemonSuccess(pokemon: p)),
      );
    });

    on<OnCapturePokemon>((event, emit) async {
      emit(SearchPokemonLoading());

      final resp = await _capturePokemonUseCase(event.pokemon);

      resp.fold((f) => emit(SearchPokemonFailure(failure: f)), (p) {});
    });

    on<OnGetCapturePokemons>((event, emit) async {
      emit(SearchPokemonLoading());

      final resp = await _getAllPokemonsUseCase();

      resp.fold(
        (f) => emit(SearchPokemonFailure(failure: f)),
        (p) => emit(SearchPokemonList(pokemons: p)),
      );
    });
  }
}
