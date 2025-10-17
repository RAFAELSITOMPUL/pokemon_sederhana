import 'package:flutter/material.dart';
import "package:pokemon_sederhana/src/pokemon.dart";

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pokemon App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      home: Pokemon(), // Langsung ke halaman Pokemon
    );
  }
}
