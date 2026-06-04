import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pokimo/models/pokemon.dart';
import 'package:pokimo/providers/pokemon_data_provider.dart';
import 'package:skeletonizer/skeletonizer.dart';

class PokemonListTile extends ConsumerWidget {
  final String pokemonURL;
  PokemonListTile({required this.pokemonURL});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final Pokemon = ref.watch(PokemonDataProvider(pokemonURL));
    return Pokemon.when(
      data: (data) {
        return _tile(context, false, data);
      },
      error: (error, StackTrace) {
        return Text('Error: $error');
      },
      loading: () {
        return _tile(context, true, null);
      },
    );
  }

  Widget _tile(BuildContext context, bool isLoading, Pokemon? pokemon) {
    return Skeletonizer(
      enabled: true,
      child: ListTile(
        title: Text(
          pokemon != null
              ? pokemon.name!.toUpperCase()
              : "currently loading name for Pokmon",
        ),
        subtitle: Text("Has ${pokemon?.moves?.length.toString() ?? 0} moves"),
      ),
    );
  }
}
