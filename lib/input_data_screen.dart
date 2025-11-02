// lib/input_data_screen.dart
import 'package:flutter/material.dart';

class InputDataScreen extends StatelessWidget {
  const InputDataScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Input Data')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: TextField(
            onSubmitted: (value) {
              // Persyaratan: Satu halaman mengirim data (pop dengan hasil)
              Navigator.pop(context, value);
            },
            decoration: const InputDecoration(
              labelText: 'Ketik data untuk dikirim...',
              border: OutlineInputBorder(),
            ),
          ),
        ),
      ),
    );
  }
}
