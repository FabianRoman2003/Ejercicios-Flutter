import 'package:flutter/material.dart';
// IMPORTANTE: Verifica que estos nombres de archivo sean los correctos en tu carpeta lib
import 'ejercicios/ejercicio_1.dart'; 
import 'ejercicios/ejercicio_2.dart';
import 'ejercicios/ejercicio_3.dart';

void main() {
  runApp(const LaboratorioApp());
}

class LaboratorioApp extends StatelessWidget {
  const LaboratorioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Laboratorio Flutter',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.teal,
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFF121212), // Fondo oscuro sólido
      ),
      home: const MenuPrincipal(),
    );
  }
}

class MenuPrincipal extends StatefulWidget {
  const MenuPrincipal({super.key});

  @override
  State<MenuPrincipal> createState() => _MenuPrincipalState();
}

class _MenuPrincipalState extends State<MenuPrincipal> {
  int _indiceSeleccionado = 0;

  // Lista de los ejercicios importados
  final List<Widget> _ejercicios = [
    const Ejercicio1(),
    const Ejercicio2(),
    const Ejercicio3(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _indiceSeleccionado = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'LABORATORIO FLUTTER',
          style: TextStyle(letterSpacing: 2, fontSize: 16, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF1E1E1E), // Color corregido
        elevation: 0,
      ),
      // Mantiene el estado de los ejercicios para que no se reinicien al cambiar de pestaña
      body: IndexedStack(
        index: _indiceSeleccionado,
        children: _ejercicios,
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.grid_view_rounded),
            label: 'Desafío 1',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.swap_horizontal_circle_outlined),
            label: 'Desafío 2',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.cloud_download_outlined),
            label: 'Desafío 3',
          ),
        ],
        currentIndex: _indiceSeleccionado,
        selectedItemColor: Colors.tealAccent,
        unselectedItemColor: Colors.grey,
        onTap: _onItemTapped,
        backgroundColor: const Color(0xFF1E1E1E), // Color corregido
        type: BottomNavigationBarType.fixed,
      ),
    );
  }
}