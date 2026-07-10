import 'dart:convert';

import 'package:http/http.dart' as http;



class PeminjamanService {


  static const String baseUrl =
      "http://localhost:8000";





  static Future<List<dynamic>> getPeminjaman() async {


    final response = await http.get(

      Uri.parse(
        "$baseUrl/peminjaman",
      ),

    );



    if(response.statusCode == 200){


      return jsonDecode(
        response.body,
      );


    }else{


      throw Exception(
        "Gagal mengambil data peminjaman"
      );


    }


  }









  Future<bool> tambahPeminjaman({


    required int userId,

    required int alatId,

    required int jumlah,

    required String tanggal,

    required String status,


  }) async {


    final response = await http.post(


      Uri.parse(
        "$baseUrl/peminjaman"
      ),


      headers:{


        "Content-Type":
        "application/json"


      },


      body:jsonEncode({


        "user_id":
        userId,


        "alat_id":
        alatId,


        "jumlah_pinjam":
        jumlah,


        "tanggal_pinjam":
        tanggal,


        "status":
        status,


      }),


    );



    return response.statusCode == 200 ||
        response.statusCode == 201;



  }









  Future<bool> updateStatus({


    required int id,

    required String status,


  }) async {



    final response = await http.put(


      Uri.parse(
        "$baseUrl/peminjaman/$id"
      ),


      headers:{


        "Content-Type":
        "application/json"

      },


      body:jsonEncode({


        "status":
        status


      }),


    );



    return response.statusCode == 200;


  }



}