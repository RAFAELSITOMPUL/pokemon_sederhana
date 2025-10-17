import 'package:flutter/material.dart';
import 'package:pokemon_sederhana/src/pokemon_detail.dart';

class Pokemon extends StatelessWidget {
  Pokemon({super.key});

  final List<String> listPokemon = [
    "Bulbasaur",
    "Charmander",
    "Squirtle",
    "Pikachu",
    "Eevee",
    "Snorlax",
    "Pokeball",
    "Jigglypuff",
    "Zubat",
  ];

  String getPokemonImage(String name) {
    return "https://img.pokemondb.net/artwork/large/${name.toLowerCase()}.jpg";
  }

  @override
  Widget build(BuildContext context) {
    listPokemon.forEach((element) {
      if (element == "Pikachu") {
        print("_print pika pika");
      } else {
        print("_print $element");
      }
    });

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pokemon sederhana App'),
        backgroundColor: Colors.blue,
      ),
      body: ListView.builder(
        itemCount: listPokemon.length,
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => PokemonDetail(
                    name: listPokemon[index],
                    imageUrl: getPokemonImage(listPokemon[index]),
                  ),
                ),
              );
            },
            child: Container(
              padding: EdgeInsets.all(20),
              child: Row(
                children: [
                  Image.network(
                    getPokemonImage(listPokemon[index]),
                    width: 80,
                    height: 80,
                    errorBuilder: (context, error, stackTrace) {
                      return Icon(Icons.catching_pokemon, size: 80);
                    },
                  ),
                  SizedBox(width: 20),
                  Text(
                    listPokemon[index],
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
