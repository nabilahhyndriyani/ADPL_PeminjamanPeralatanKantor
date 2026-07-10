import 'package:flutter/material.dart';
import '../models/alat_model.dart';

class FormPeminjaman extends StatefulWidget {
  final AlatModel alat;

  const FormPeminjaman({
    super.key,
    required this.alat,
  });

  @override
  State<FormPeminjaman> createState() => _FormPeminjamanState();
}

class _FormPeminjamanState extends State<FormPeminjaman> {
  final TextEditingController tanggalController = TextEditingController();
  final TextEditingController keperluanController = TextEditingController();

  Future<void> pilihTanggal() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2035),
    );

    if (picked != null) {
      tanggalController.text =
          "${picked.day}/${picked.month}/${picked.year}";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F7FA),
      appBar: AppBar(
        backgroundColor: const Color(0xff2563EB),
        title: const Text(
          "Form Peminjaman",
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Card(
          elevation: 5,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                const Icon(
                  Icons.inventory_2,
                  size: 70,
                  color: Color(0xff2563EB),
                ),

                const SizedBox(height: 15),

                Text(
                  widget.alat.namaAlat,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 25),

                TextField(
                  controller: tanggalController,
                  readOnly: true,
                  onTap: pilihTanggal,
                  decoration: InputDecoration(
                    labelText: "Tanggal Pinjam",
                    prefixIcon: const Icon(Icons.calendar_today),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                TextField(
                  controller: keperluanController,
                  maxLines: 4,
                  decoration: InputDecoration(
                    labelText: "Keperluan",
                    prefixIcon: const Icon(Icons.edit),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xff2563EB),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    onPressed: () {
                      if (tanggalController.text.isEmpty ||
                          keperluanController.text.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Lengkapi semua data"),
                          ),
                        );
                        return;
                      }

                      showDialog(
                        context: context,
                        builder: (_) => AlertDialog(
                          title: const Text("Berhasil"),
                          content: const Text(
                            "Pengajuan peminjaman berhasil dikirim.",
                          ),
                          actions: [
                            ElevatedButton(
                              onPressed: () {
                                Navigator.pop(context);
                                Navigator.pop(context);
                              },
                              child: const Text("OK"),
                            ),
                          ],
                        ),
                      );
                    },
                    icon: const Icon(Icons.send),
                    label: const Text("Ajukan"),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}