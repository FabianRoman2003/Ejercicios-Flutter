import 'package:flutter/material.dart';
import 'ejercicios/ejercicio_1.dart';
import 'ejercicios/ejercicio_2.dart';
import 'ejercicios/ejercicio_3.dart'; // Importación del Desafío 3

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Laboratorio Flutter',
      theme: ThemeData(
        useMaterial3: true,
        primarySwatch: Colors.blue,
      ),
      home: const Ejercicio3(), // Apuntamos al último desafío
    );
  }
}