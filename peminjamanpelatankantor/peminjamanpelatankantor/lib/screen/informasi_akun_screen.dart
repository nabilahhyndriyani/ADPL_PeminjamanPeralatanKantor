import 'package:flutter/material.dart';

class InformasiAkunScreen extends StatelessWidget {

  final String nama;
  final String nip;
  final String email;

  const InformasiAkunScreen({
    super.key,
    required this.nama,
    required this.nip,
    required this.email,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Informasi Akun"),
      ),

      body: Padding(

        padding: const EdgeInsets.all(20),

        child: Column(

          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            Text("Nama : $nama"),
            const SizedBox(height:15),

            Text("NIP : $nip"),
            const SizedBox(height:15),

            Text("Email : $email"),

          ],

        ),

      ),

    );

  }

}