import 'package:flutter/material.dart';

class TentangAplikasiScreen extends StatelessWidget {
  const TentangAplikasiScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title: const Text("Tentang Aplikasi"),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            const Icon(
              Icons.inventory_2,
              size: 80,
            ),

            const SizedBox(height: 20),

            const Text(
              "Sistem Peminjaman Alat",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            const Text(
              """
Aplikasi ini digunakan untuk melakukan peminjaman alat secara digital.

Fitur aplikasi:
• Melihat katalog alat
• Mengajukan peminjaman
• Melihat riwayat peminjaman
• Mengelola akun pengguna

Versi Aplikasi:
1.0.0
              """,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
              ),
            ),

          ],
        ),
      ),

    );
  }
}