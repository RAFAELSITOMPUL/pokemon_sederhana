import 'package:flutter/material.dart';

class PokemonDetail extends StatelessWidget {
  final String name;
  final String imageUrl;

  const PokemonDetail({super.key, required this.name, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text(name),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.network(
              imageUrl,
              width: 300,
              height: 300,
              errorBuilder: (context, error, stackTrace) {
                return Icon(Icons.catching_pokemon, size: 300);
              },
            ),
            SizedBox(height: 30),
            Text(
              name,
              style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
