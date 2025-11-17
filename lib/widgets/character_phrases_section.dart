import 'package:flutter/material.dart';
import '../models/character.dart';
import '../theme/app_theme.dart';

class CharacterPhrasesSection extends StatelessWidget {
  final Character character;

  const CharacterPhrasesSection({
    super.key,
    required this.character,
  });

  @override
  Widget build(BuildContext context) {
    final phrases = character.phrases;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Divider(thickness: 1, height: 32),
        const Text(
          'Famous Phrases',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.red,
          ),
        ),
        const SizedBox(height: 12),
        if (phrases.isEmpty)
          const Text(
            'No phrases found.',
            style: TextStyle(fontSize: 16, color: Colors.black54),
          )
        else
          Container(
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: AppRadius.small, // antes BorderRadius.circular(12)
              border: Border.all(color: Colors.black12),
              boxShadow: AppShadows.normal, // opcional: añade la sombra definida
            ),
            child: Column(
              children: phrases.map((phrase) {
                return Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 14),
                  decoration: const BoxDecoration(
                    border: Border(
                      bottom: BorderSide(color: Colors.black12),
                    ),
                  ),
                  child: Text(
                    '"$phrase"',
                    style: AppTextStyles.subtitle.copyWith(fontSize: 15),
                  ),
                );
              }).toList(),
            ),
          ),
      ],
    );
  }
}
