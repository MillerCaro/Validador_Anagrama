import 'package:flutter/material.dart';
import 'anagrama_vista.dart';

void main() {
  runApp(const AnagramApp());
}

class AnagramApp extends StatelessWidget {
  const AnagramApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Verificador de Anagramas',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const AnagramaVista(),
    );
  }
}
