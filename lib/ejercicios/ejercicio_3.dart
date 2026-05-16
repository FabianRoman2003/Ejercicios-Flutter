import 'package:flutter/material.dart';

class Ejercicio3 extends StatelessWidget {
  const Ejercicio3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Desafío 3: Feedback de Usuario'),
        backgroundColor: Colors.blueGrey[900],
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Cargando recurso de alta resolución...',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.blueGrey),
            ),
            const SizedBox(height: 20),
            Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.blueAccent, width: 3),
                borderRadius: BorderRadius.circular(15),
                color: Colors.grey[200], // Fondo de contraste
              ),
              clipBehavior: Clip.hardEdge,
              child: Image.network(
                // Inyectamos una imagen 4K nativa para forzar latencia de red
                'https://images.unsplash.com/photo-1506748686214-e9df14d4d9d0?w=3000&q=80',
                fit: BoxFit.cover,
                // El motor matemático de intercepción de carga
                loadingBuilder: (BuildContext context, Widget child, ImageChunkEvent? loadingProgress) {
                  // Si el objeto es nulo, la descarga terminó al 100%
                  if (loadingProgress == null) {
                    return child; 
                  }
                  
                  // Si sigue descargando, calculamos la métrica y dibujamos el indicador
                  return Center(
                    child: CircularProgressIndicator(
                      // Calcula el porcentaje exacto si el servidor reporta el peso total del archivo
                      value: loadingProgress.expectedTotalBytes != null
                          ? loadingProgress.cumulativeBytesLoaded / loadingProgress.expectedTotalBytes!
                          : null, 
                      color: Colors.blueAccent,
                      strokeWidth: 5,
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}