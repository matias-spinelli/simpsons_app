import 'package:flutter/material.dart';

class TestImagePage extends StatelessWidget {
  const TestImagePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF8DC), // amarillo Simpsons suave
      appBar: AppBar(
        title: const Text('Donut Test 🍩'),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Image.asset('assets/images/donut.jpg'),
      ),
    );
  }
}
