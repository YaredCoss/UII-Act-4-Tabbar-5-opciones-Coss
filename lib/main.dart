import 'package:flutter/material.dart';
// Importamos los archivos desde la carpeta específica usando rutas relativas
import ' mis_paginas_tab/pantalla_inicio.dart';
import ' mis_paginas_tab/pantalla_progreso.dart';
import ' mis_paginas_tab/pantalla_categorias.dart';
import ' mis_paginas_tab/pantalla_mazo.dart';
import ' mis_paginas_tab/pantalla_tarjeta.dart';

void main() => runApp(const MiAppFlashcards());

class MiAppFlashcards extends StatelessWidget {
  const MiAppFlashcards({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flashcards Estudio',
      initialRoute: '/',
      routes: {
        '/': (context) => const MainWrapper(),
      },
    );
  }
}

class MainWrapper extends StatefulWidget {
  const MainWrapper({super.key});

  @override
  State<MainWrapper> createState() => _MainWrapperState();
}

class _MainWrapperState extends State<MainWrapper> {
  int _indiceActual = 0;

  final List<Widget> _pantallas = [
    const PantallaInicio(),
    const PantallaProgreso(),
    const PantallaCategorias(),
    const PantallaMazo(),
    const PantallaTarjeta(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Flashcards Estudio',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF333333),
      ),
      body: _pantallas[_indiceActual],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _indiceActual,
        // Color cuando el ítem está seleccionado
        selectedItemColor: Colors.blueAccent, 
        // Color negro fuerte para iconos no seleccionados
        unselectedItemColor: Colors.black87, 
        // Estilo para el texto no seleccionado (Negro y negrita opcional)
        unselectedLabelStyle: const TextStyle(
          color: Colors.black87, 
          fontWeight: FontWeight.w600
        ),
        onTap: (index) {
          setState(() {
            _indiceActual = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Inicio'),
          BottomNavigationBarItem(icon: Icon(Icons.auto_graph), label: 'Progreso'),
          BottomNavigationBarItem(icon: Icon(Icons.list), label: 'Categorias'),
          BottomNavigationBarItem(icon: Icon(Icons.layers), label: 'Mazo'),
          BottomNavigationBarItem(icon: Icon(Icons.style), label: 'Tarjetas'),
        ],
      ),
    );
  }
}