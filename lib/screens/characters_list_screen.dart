import 'package:flutter/material.dart';
import '../models/character.dart';
import '../services/api_service.dart';
import '../widgets/character_grid.dart';
import '../widgets/error_view.dart';

class CharactersListScreen extends StatefulWidget {
  const CharactersListScreen({super.key});

  @override
  State<CharactersListScreen> createState() => _CharactersListScreenState();
}

class _CharactersListScreenState extends State<CharactersListScreen> {
  final ApiService apiService = ApiService();
  late Future<Map<String, dynamic>> charactersFuture;

  @override
  void initState() {
    super.initState();
    charactersFuture = apiService.fetchCharacters();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Simpsons Characters')),
      body: FutureBuilder<Map<String, dynamic>>(
        future: charactersFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return ErrorView(message: 'Error: ${snapshot.error}');
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const ErrorView(message: 'No characters found');
          } else {
            final characters = snapshot.data!['characters'] as List<Character>;
            return CharacterGrid(characters: characters);
          }
        },
      ),
    );
  }
}
