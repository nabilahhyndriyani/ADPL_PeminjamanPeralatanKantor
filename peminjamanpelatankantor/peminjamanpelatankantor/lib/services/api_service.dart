import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/alat_model.dart';



class ApiService {


  final String baseUrl =
      "http://127.0.0.1:8000";




  Future<List<AlatModel>> getAlat() async {



    try {



      final response =
      await http.get(

        Uri.parse(
          "$baseUrl/alat/"
        ),

        headers: {

          "Accept":
          "application/json",

        },

      );





      if(response.statusCode == 200){



        List data =
        jsonDecode(
          response.body,
        );




        return data
            .map(

              (item) =>
              AlatModel.fromJson(item),

        )
            .toList();



      }else{



        throw Exception(
          "Gagal mengambil data alat",
        );



      }





    }catch(e){



      throw Exception(
        e.toString(),
      );



    }



  }



}