import 'package:flutter/material.dart';
import '../models/character.dart';
import '../services/api_service.dart';
import 'character_detail_screen.dart';
import '../widgets/network_image_with_placeholder.dart';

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
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No characters found'));
          } else {
            final characters = snapshot.data!['characters'] as List<Character>;

            return GridView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: 0.70,
              ),
              itemCount: characters.length,
              itemBuilder: (context, index) {
                final character = characters[index];
                return TweenAnimationBuilder<double>(
                  duration: const Duration(milliseconds: 150),
                  tween: Tween(begin: 1.0, end: 1.0),
                  builder: (context, scale, child) => GestureDetector(
                    onTapDown: (_) => setState(() {
                      // Simula "hover" al presionar
                      scale = 0.97;
                    }),
                    onTapUp: (_) => setState(() {
                      scale = 1.0;
                    }),
                    onTapCancel: () => setState(() {
                      scale = 1.0;
                    }),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              CharacterDetailScreen(character: character),
                        ),
                      );
                    },
                    child: AnimatedScale(
                      scale: scale,
                      duration: const Duration(milliseconds: 120),
                      curve: Curves.easeOut,
                      child: Card(
                        color: Colors.yellow[100],
                        elevation: 4, // 🌟 sombra sutil
                        shadowColor: Colors.black26,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: AspectRatio(
                                  aspectRatio: 1,
                                  child: NetworkImageWithPlaceholder(
                                    imageUrl: character.image,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                            ),
                            // 🔹 Centrado vertical del texto
                            Expanded(
                              child: Align(
                                alignment: const Alignment(0, -0.3), // 👈 un poco más arriba del centro
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                  child: Text(
                                    character.name,
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            );
          }
        },
      ),
    );
  }
}
