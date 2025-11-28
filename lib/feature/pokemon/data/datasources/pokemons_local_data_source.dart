import 'package:poke_api_arquitecture/core/errror/failure.dart';
import 'package:poke_api_arquitecture/feature/pokemon/data/models/pokemon_model.dart';
import 'package:poke_api_arquitecture/feature/pokemon/domain/entities/pokemon.dart';
import 'package:hive_flutter/hive_flutter.dart';

abstract class PokemonsLocalDataSource {
  Future<bool> capturePokemon(Pokemon pokemon);
  Future<List<PokemonModel>> getCapturedPokemons();
}

class HivePokemonLocalDataSourceImpl implements PokemonsLocalDataSource {
  HivePokemonLocalDataSourceImpl() {
    Hive.initFlutter();
  }

  @override
  Future<bool> capturePokemon(Pokemon pokemon) async {
    try {
      Box<dynamic> box = await Hive.openBox('pokemons');

      box.put(pokemon.id, PokemonModel.fromEntity(pokemon).toJson());

      return true;
    } catch (errror) {
      throw LocalFailure();
    }
  }

  @override
  Future<List<PokemonModel>> getCapturedPokemons() async {
    try {
      Box<dynamic> box = await Hive.openBox('pokemons');

      return box.values.map((p) => PokemonModel.fromJson(p)).toList();
    } catch (errror) {
      throw LocalFailure();
    }
  }
}
