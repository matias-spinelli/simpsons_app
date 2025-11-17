import 'package:flutter/material.dart';
import 'screens/characters_list_screen.dart';
import 'theme/app_theme.dart'; // 👈 asegurate de que la ruta sea correcta

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Simpsons App',
      theme: AppTheme.lightTheme, // 👈 usamos el theme centralizado
      home: const CharactersListScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
