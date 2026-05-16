import 'package:flutter/material.dart';

class Ejercicio2 extends StatefulWidget {
  const Ejercicio2({super.key});

  @override
  State<Ejercicio2> createState() => _Ejercicio2State();
}

class _Ejercicio2State extends State<Ejercicio2> {
  // 1. VARIABLE DE ESTADO
  // Controla matemáticamente qué imagen debe renderizarse en pantalla
  bool _mostrarLocal = true;

  // 2. FUNCIÓN DISPARADORA
  // Invierte el valor booleano y fuerza el rediseño de la interfaz mediante setState
  void _conmutarImagen() {
    setState(() {
      _mostrarLocal = !_mostrarLocal;
    });
  }

  @override
  Widget build(BuildContext context) {
    // 3. LA PISTA APLICADA: Lógica if-else para definir el Widget antes del return
    Widget imagenActual;

    if (_mostrarLocal) {
      // Opción A: Imagen desde los recursos locales del proyecto
      imagenActual = Image.asset(
        'assets/yamal.png',
        width: 300,
        height: 300,
        fit: BoxFit.cover,
      );
    } else {
      // Opción B: Imagen descargada en tiempo real mediante URL de Internet
      imagenActual = Image.network(
        'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl.jpg',
        width: 300,
        height: 300,
        fit: BoxFit.cover,
        // Indicador de carga por si la conexión a internet es lenta
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return const SizedBox(
            width: 300,
            height: 300,
            child: Center(child: CircularProgressIndicator()),
          );
        },
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Desafío 2: Botón Toggle'),
        backgroundColor: Colors.blueGrey[900],
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Contenedor visual estético para la imagen activa
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.blueGrey, width: 3),
                borderRadius: BorderRadius.circular(12),
              ),
              clipBehavior: Clip.hardEdge,
              child: imagenActual, // Aquí se inyecta el resultado del if-else
            ),
            
            const SizedBox(height: 30),
            
            // Botón interactivo
            ElevatedButton.icon(
              onPressed: _conmutarImagen,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                backgroundColor: Colors.blueAccent,
                foregroundColor: Colors.white,
              ),
              icon: const Icon(Icons.swap_horiz),
              label: Text(
                _mostrarLocal ? 'Cambiar a Imagen Web' : 'Cambiar a Imagen Local',
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}