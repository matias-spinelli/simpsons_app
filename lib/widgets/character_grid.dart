import 'package:flutter/material.dart';
import '../models/character.dart';
import 'character_card.dart';
import '../theme/app_theme.dart';

class CharacterGrid extends StatelessWidget {
  final List<Character> characters;

  const CharacterGrid({super.key, required this.characters});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: AppSpaces.medium, // antes EdgeInsets.symmetric(horizontal:16, vertical:20)
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        childAspectRatio: 0.70,
      ),
      itemCount: characters.length,
      itemBuilder: (context, index) {
        final character = characters[index];
        return CharacterCard(character: character);
      },
    );
  }
}
