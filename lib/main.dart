import 'package:flutter/material.dart';
import 'tarjeta.dart';
import 'categoria.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ExplorePage(),
    );
  }
}

class ExplorePage extends StatelessWidget {
  const ExplorePage({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Explore Categories',
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: const [
          Icon(Icons.menu, color: Colors.black54),
          SizedBox(width: 12),
          Icon(Icons.search, color: Colors.black54),
          SizedBox(width: 12),
          Icon(Icons.notifications_none, color: Colors.black54),
          SizedBox(width: 16),
        ],
      ),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          const SizedBox(height: 20),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              'Mi perfil',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.black54,
              ),
            ),
          ),

          const SizedBox(height: 10),
          const ProfileCard(),
          const SizedBox(height: 24),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              'Categorías',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.black54,
              ),
            ),
          ),

          const SizedBox(height: 10),
          CategoryItem(titulo: 'Diseño',       color: const Color.fromARGB(255, 106, 63, 181)),
          CategoryItem(titulo: 'Programacion',   color: const Color.fromARGB(255, 150, 100, 0)),
          CategoryItem(titulo: 'Multimedia',          color: const Color.fromARGB(255, 34, 41, 255)),

        ],
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1,
        unselectedItemColor: Colors.black38,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined),     label: 'Inicio'),
          BottomNavigationBarItem(icon: Icon(Icons.person),            label: 'Perfil'),
          BottomNavigationBarItem(icon: Icon(Icons.explore_outlined),  label: 'Explorar'),
          BottomNavigationBarItem(icon: Icon(Icons.settings_outlined), label: 'Config'),
        ],
      ),

    );
  }
}