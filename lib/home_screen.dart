// lib/home_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_navigation_demo/detail_screen.dart';
import 'package:flutter_navigation_demo/profile_screen.dart';
import 'package:flutter_navigation_demo/settings_screen.dart';

// --- Perbaikan 1: Pastikan StatefulWidget memiliki kelas State ---
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  // Daftar halaman/widget untuk BottomNavigationBar
  final List<Widget> _pages = [
    TabPage(), // Halaman Home
    SettingsScreen(), // Halaman Settings
    ProfileScreen(), // Halaman Profile
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Navigasi & M3 Demo'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      // Menampilkan halaman yang dipilih
      body: Center(child: _pages.elementAt(_selectedIndex)),
      // --- Perbaikan 2: Pastikan BottomNavigationBar memiliki properti 'items' ---
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          // Parameter 'items' wajib
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Theme.of(context).colorScheme.primary,
        onTap: _onItemTapped,
      ),
    );
  }
}

// Widget sederhana untuk Tab Home (Sudah benar menggunakan Navigator.push)
class TabPage extends StatelessWidget {
  const TabPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Home Tab", style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 20),
          ElevatedButton(
            // Persyaratan: Navigator.push()
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const DetailScreen()),
              );
            },
            child: const Text('Buka Halaman Detail (push)'),
          ),
        ],
      ),
    );
  }
}
