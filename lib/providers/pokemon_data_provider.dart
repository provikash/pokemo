import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get_it/get_it.dart';
import 'package:pokimo/models/pokemon.dart';
import 'package:pokimo/services/http_service.dart';

final PokemonDataProvider = FutureProvider.family<Pokemon?, String>((
  ref,
  url,
) async {
  HttpService _httpService = GetIt.instance.get<HttpService>();
  Response? res = await _httpService.get(url);

  if (res != null) {
    return Pokemon.fromJson(res.data!);
  }
  return null;
});
