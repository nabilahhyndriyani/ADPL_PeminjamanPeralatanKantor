import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/alat_model.dart';

class AlatService {

  static const String baseUrl =
      "http://127.0.0.1:8000/alat";

  // ==========================
  // GET
  // ==========================

  Future<List<AlatModel>> getAlat() async {

    final response = await http.get(
      Uri.parse(baseUrl),
    );

    if (response.statusCode == 200) {

      final List data =
          jsonDecode(response.body);

      return data
          .map(
            (e) => AlatModel.fromJson(e),
          )
          .toList();

    } else {

      throw Exception(
        "Gagal mengambil data alat",
      );

    }

  }

  // ==========================
  // POST
  // ==========================

  Future<void> tambahAlat({

    required String namaAlat,
    required String kategori,
    required int stok,

  }) async {

    final response = await http.post(

      Uri.parse(baseUrl),

      headers: {
        "Content-Type": "application/json",
      },

      body: jsonEncode({

        "nama_alat": namaAlat,
        "kategori": kategori,
        "stok": stok,

      }),

    );

    if (response.statusCode != 200 &&
        response.statusCode != 201) {

      throw Exception(
        "Gagal menambah alat",
      );

    }

  }

  // ==========================
  // PUT
  // ==========================

  Future<void> updateAlat({

    required int id,
    required String namaAlat,
    required String kategori,
    required int stok,

  }) async {

    final response = await http.put(

      Uri.parse("$baseUrl/$id"),

      headers: {
        "Content-Type": "application/json",
      },

      body: jsonEncode({

        "nama_alat": namaAlat,
        "kategori": kategori,
        "stok": stok,

      }),

    );

    if (response.statusCode != 200) {

      throw Exception(
        "Gagal update alat",
      );

    }

  }

  // ==========================
  // DELETE
  // ==========================

  Future<void> hapusAlat(
    int id,
  ) async {

    final response = await http.delete(

      Uri.parse(
        "$baseUrl/$id",
      ),

    );

    if (response.statusCode != 200) {

      throw Exception(
        "Gagal menghapus alat",
      );

    }

  }

}