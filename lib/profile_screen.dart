// lib/profile_screen.dart (Kode Lengkap)
import 'package:flutter/material.dart';
import 'package:flutter_navigation_demo/input_data_screen.dart'; // Pastikan ini ada

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key}); // Perbaikan: Tambahkan {super.key}

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // Warning: private field _profileData could be 'final' -> Dihilangkan karena nilainya berubah
  String _profileData = "Data Profil Awal";

  Future<void> _navigateAndSend() async {
    // Navigator.push() untuk membuka halaman, dan 'await' untuk menunggu hasil pop
    final result = await Navigator.push(
      // Warning: local variable 'result' is not used -> akan digunakan di bawah
      context,
      MaterialPageRoute(builder: (context) => const InputDataScreen()),
    );

    // Memperbarui state jika data diterima (Menggunakan 'result')
    if (result != null && result is String) {
      setState(() {
        _profileData = result;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text('Halaman Profil', style: TextStyle(fontSize: 24)),
          const SizedBox(height: 20),
          // Menampilkan data yang diterima (Menggunakan '_profileData')
          Text(
            'Data Terbaru: $_profileData', // Warning: '_profileData' is not used -> kini digunakan
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: _navigateAndSend,
            child: const Text('Kirim Data ke Halaman Ini'),
          ),
        ],
      ),
    );
  }
}
