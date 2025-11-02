// lib/detail_screen.dart
import 'package:flutter/material.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Halaman Detail')),
      body: Center(
        child: ElevatedButton(
          // Persyaratan: Navigator.pop()
          onPressed: () {
            Navigator.pop(context);
          },
          child: const Text('Kembali (pop)'),
        ),
      ),
    );
  }
}
