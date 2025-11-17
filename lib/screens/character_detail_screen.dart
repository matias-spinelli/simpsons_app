import 'package:flutter/material.dart';
import '../models/character.dart';
import '../theme/app_theme.dart';
import '../widgets/network_image_with_placeholder.dart';
import '../widgets/character_info_row.dart';
import '../widgets/character_phrases_section.dart';

class CharacterDetailScreen extends StatelessWidget {
  final Character character;

  const CharacterDetailScreen({super.key, required this.character});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightYellow,
      appBar: AppBar(
        title: Text(character.name),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Hero(
              tag: 'character_${character.id}',
              child: ClipRRect(
                borderRadius:
                    const BorderRadius.vertical(bottom: Radius.circular(24)),
                child: NetworkImageWithPlaceholder(
                  imageUrl: character.image,
                  height: 320,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 24),
            Padding(
              padding: AppSpaces.medium,
              child: Card(
                color: AppColors.white,
                elevation: 6,
                shadowColor: Colors.black26,
                shape: RoundedRectangleBorder(
                  borderRadius: AppRadius.large,
                ),
                child: Padding(
                  padding: AppSpaces.medium,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Text(
                          character.name,
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            color: AppColors.blue,
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      CharacterInfoRow(label: 'Occupation:', value: character.occupation),
                      CharacterInfoRow(label: 'Status:', value: character.status),
                      CharacterInfoRow(label: 'Gender:', value: character.gender),
                      CharacterPhrasesSection(character: character),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}
