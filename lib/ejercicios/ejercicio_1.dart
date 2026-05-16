import 'package:flutter/material.dart';

class Ejercicio1 extends StatelessWidget {
  const Ejercicio1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Desafío 1: BoxFit'),
        backgroundColor: Colors.blueGrey[900],
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text(
              'Análisis Visual de BoxFit (Contenedores de 200x200)',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            _buildTargetaImagen('BoxFit.contain (No deforma, deja vacíos)', BoxFit.contain),
            _buildTargetaImagen('BoxFit.cover (No deforma, recorta bordes)', BoxFit.cover),
            _buildTargetaImagen('BoxFit.fill (Deforma para llenar todo)', BoxFit.fill),
          ],
        ),
      ),
    );
  }

  Widget _buildTargetaImagen(String titulo, BoxFit fitMode) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 25.0),
      child: Column(
        children: [
          Text(
            titulo,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.blue),
          ),
          const SizedBox(height: 8),
          Container(
            width: 200,
            height: 200,
            decoration: BoxDecoration(
              color: Colors.grey[300], // Fondo para notar los espacios vacíos
              border: Border.all(color: Colors.red, width: 2), // Límite estricto
            ),
            child: Image.asset(
              'assets/yamal.png',
              fit: fitMode,
            ),
          ),
        ],
      ),
    );
  }
}