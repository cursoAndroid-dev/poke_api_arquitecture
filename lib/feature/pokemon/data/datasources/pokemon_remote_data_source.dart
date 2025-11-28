import 'package:poke_api_arquitecture/feature/pokemon/data/models/pokemon_model.dart';
import 'package:dio/dio.dart';

abstract class PokemonRemoteDataSource {
  Future<PokemonModel> getPokemon(int id);
}

class PokemonRemoteDataSourceImpl implements PokemonRemoteDataSource {
  final Dio dio = Dio();
  @override
  Future<PokemonModel> getPokemon(int id) async {
    final resp = await dio.get("https://pokeapi.co/api/v2/pokemon/$id/");

    return PokemonModel.fromJson(resp.data);
  }
}
