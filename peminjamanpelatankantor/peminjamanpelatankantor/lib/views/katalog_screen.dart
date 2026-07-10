import 'package:flutter/material.dart';

import '../models/alat_model.dart';
import '../services/alat_service.dart';
import '../services/peminjaman_service.dart';

class KatalogScreen extends StatefulWidget {

  final int userId;

  const KatalogScreen({
    super.key,
    required this.userId,
  });

  @override
  State<KatalogScreen> createState() =>
      _KatalogScreenState();
}

class _KatalogScreenState
    extends State<KatalogScreen> {

  final AlatService alatService =
      AlatService();

  final PeminjamanService
      peminjamanService =
      PeminjamanService();

  List<AlatModel> alat = [];

  List<AlatModel> hasilCari = [];

  bool loading = true;

  @override
  void initState() {

    super.initState();

    loadData();

  }

  // ==========================
  // LOAD DATA
  // ==========================

  Future<void> loadData() async {

    try {

      final data =
          await alatService.getAlat();

      setState(() {

        alat = data;

        hasilCari = data;

        loading = false;

      });

    } catch (e) {

      setState(() {

        loading = false;

      });

      ScaffoldMessenger.of(context)
          .showSnackBar(

        SnackBar(

          content: Text(
            "Gagal mengambil data : $e",
          ),

        ),

      );

    }

  }

  // ==========================
  // SEARCH
  // ==========================

  void cari(String value) {

    setState(() {

      hasilCari = alat.where((item) {

        return item.namaAlat
            .toLowerCase()
            .contains(
              value.toLowerCase(),
            );

      }).toList();

    });

  }

  // ==========================
  // DIALOG PINJAM
  // ==========================

  void dialogPinjam(
      AlatModel item) {

    final jumlahController =
        TextEditingController();
        showDialog(

  context: context,

  builder: (context) {

    return AlertDialog(

      title: Text(
        "Pinjam ${item.namaAlat}",
      ),

      content: TextField(

        controller: jumlahController,

        keyboardType: TextInputType.number,

        decoration: const InputDecoration(

          labelText: "Jumlah Pinjam",

          border: OutlineInputBorder(),

        ),

      ),

      actions: [

        TextButton(

          onPressed: () {

            Navigator.pop(context);

          },

          child: const Text(
            "Batal",
          ),

        ),

        ElevatedButton(

          onPressed: () async {

            final jumlah = int.tryParse(
              jumlahController.text,
            ) ?? 0;

            if (jumlah <= 0) {

              ScaffoldMessenger.of(context)
                  .showSnackBar(

                const SnackBar(

                  content: Text(
                    "Jumlah tidak valid",
                  ),

                ),

              );

              return;

            }

            if (jumlah > item.stok) {

              ScaffoldMessenger.of(context)
                  .showSnackBar(

                const SnackBar(

                  content: Text(
                    "Stok tidak mencukupi",
                  ),

                ),

              );

              return;

            }

            final berhasil =
                await peminjamanService
                    .tambahPeminjaman(

              userId: widget.userId,

              alatId: item.id,

              jumlah: jumlah,

              tanggal: DateTime.now()
                  .toString()
                  .substring(0, 10),

              status: "Menunggu",

            );

            if (!mounted) return;

            Navigator.pop(context);

            ScaffoldMessenger.of(context)
                .showSnackBar(

              SnackBar(

                content: Text(

                  berhasil
                      ? "Pengajuan berhasil"
                      : "Pengajuan gagal",

                ),

              ),

            );

            if (berhasil) {

              loadData();

            }

          },

          child: const Text(
            "Pinjam",
          ),

        ),

      ],

    );

  },

);

}
  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        backgroundColor: const Color(0xff2563EB),

        title: const Text(

          "Katalog Peminjaman",

          style: TextStyle(
            color: Colors.white,
          ),

        ),

      ),

      body: loading

          ? const Center(
              child: CircularProgressIndicator(),
            )

          : Column(

              children: [

                Padding(

                  padding: const EdgeInsets.all(15),

                  child: TextField(

                    onChanged: cari,

                    decoration: InputDecoration(

                      hintText: "Cari peralatan...",

                      prefixIcon:
                          const Icon(Icons.search),

                      border: OutlineInputBorder(

                        borderRadius:
                            BorderRadius.circular(15),

                      ),

                    ),

                  ),

                ),

                Expanded(

                  child: hasilCari.isEmpty

                      ? const Center(

                          child: Text(
                            "Data tidak ditemukan",
                          ),

                        )

                      : ListView.builder(

                          itemCount: hasilCari.length,

                          itemBuilder:
                              (context, index) {

                            final item =
                                hasilCari[index];

                            return Card(

                              margin:
                                  const EdgeInsets.symmetric(

                                horizontal: 12,

                                vertical: 8,

                              ),

                              elevation: 3,

                              shape:
                                  RoundedRectangleBorder(

                                borderRadius:
                                    BorderRadius.circular(
                                  12,
                                ),

                              ),

                              child: Padding(

                                padding:
                                    const EdgeInsets.all(
                                  16,
                                ),

                                child: Column(

                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,

                                  children: [
                                    Text(
  item.namaAlat,
  style: const TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
  ),
),

const SizedBox(height: 12),

Row(
  children: [
    const Icon(
      Icons.category,
      size: 18,
      color: Colors.blue,
    ),
    const SizedBox(width: 8),
    Expanded(
      child: Text(
        "Kategori : ${item.kategori}",
      ),
    ),
  ],
),

const SizedBox(height: 8),

Row(
  children: [
    const Icon(
      Icons.inventory_2,
      size: 18,
      color: Colors.green,
    ),
    const SizedBox(width: 8),
    Text(
      "Stok : ${item.stok}",
      style: const TextStyle(
        fontWeight: FontWeight.bold,
      ),
    ),
  ],
),

const SizedBox(height: 20),

SizedBox(
  width: double.infinity,
  height: 45,
  child: ElevatedButton(

    onPressed: item.stok > 0
        ? () {
            dialogPinjam(item);
          }
        : null,

    style: ElevatedButton.styleFrom(
      backgroundColor: const Color(0xff2563EB),
      foregroundColor: Colors.white,
    ),

    child: Text(
      item.stok > 0
          ? "Pinjam"
          : "Stok Habis",
    ),

  ),
),

                                  ],

                                ),

                              ),

                            );

                          },

                        ),

                ),

              ],

            ),

    );

  }

}