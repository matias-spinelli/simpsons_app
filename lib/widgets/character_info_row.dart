import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class CharacterInfoRow extends StatelessWidget {
  final String label;
  final String value;

  const CharacterInfoRow({
    super.key,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppSpaces.small, // antes symmetric(vertical:6.0)
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 110,
            child: Text(
              label,
              style: AppTextStyles.title.copyWith(
                fontSize: 16,
                color: AppColors.blue,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value.isNotEmpty ? value : '—',
              style: AppTextStyles.subtitle.copyWith(fontSize: 16, color: AppColors.black),
            ),
          ),
        ],
      ),
    );
  }
}
