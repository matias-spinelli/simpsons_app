import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class ErrorView extends StatelessWidget {
  final String message;

  const ErrorView({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: AppSpaces.medium,
        child: Text(
          message,
          textAlign: TextAlign.center,
          style: AppTextStyles.subtitle.copyWith(color: Colors.black54),
        ),
      ),
    );
  }
}
