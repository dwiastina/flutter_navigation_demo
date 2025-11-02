// lib/main.dart
import 'package:flutter/material.dart';
import 'package:flutter_navigation_demo/home_screen.dart'; // <<< PASTIKAN INI DIIMPOR

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Navigation Demo',
      // Mengaktifkan Material 3
      theme: ThemeData(useMaterial3: true, primarySwatch: Colors.blue),
      // UBAH DARI MyHomePage() ke HomeScreen()
      home:
          const HomeScreen(), // <<< SOLUSI UTAMA: Mengarahkan ke BottomNavigationBar
    );
  }
}
