import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const App3CE());
}

class App3CE extends StatelessWidget {
  const App3CE({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '3CE - Construction et Etudes',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFE8671A),
        ),
        fontFamily: 'Roboto',
      ),
      home: const HomeScreen(),
    );
  }
}