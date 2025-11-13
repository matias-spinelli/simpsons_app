import 'package:flutter/material.dart';
import '../models/character.dart';

class CharacterDetailScreen extends StatelessWidget {
  final Character character;

  const CharacterDetailScreen({super.key, required this.character});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(character.name)),
      body: Column(
        children: [
          Image.network(character.image, fit: BoxFit.cover),
          const SizedBox(height: 16),
          Text('Name: ${character.name}', style: const TextStyle(fontSize: 20)),
          Text('Gender: ${character.gender}', style: const TextStyle(fontSize: 16)),
        ],
      ),
    );
  }
}
