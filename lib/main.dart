import 'package:flutter/material.dart';
import 'screens/characters_list_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Simpsons App',
      theme: ThemeData(
        primaryColor: Colors.yellow[700],
        scaffoldBackgroundColor: Colors.yellow[50],
        colorScheme: ColorScheme.fromSwatch().copyWith(
          secondary: Colors.blue, // para botones, etc
        ),
        fontFamily: 'Arial',
      ),
      home: const CharactersListScreen(),
    );
  }
}
