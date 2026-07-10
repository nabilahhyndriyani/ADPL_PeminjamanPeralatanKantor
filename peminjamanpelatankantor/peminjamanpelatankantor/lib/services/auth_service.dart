import 'dart:convert';

import 'package:http/http.dart' as http;



class AuthService {


  final String baseUrl =
      "http://127.0.0.1:8000";




  Future<Map<String,dynamic>?> login(

      String nip,

      String password,

      ) async {



    try {



      final response = await http.post(



        Uri.parse(
          "$baseUrl/auth/login",
        ),



        headers: {


          "Content-Type":
          "application/json",


        },



        body: jsonEncode({


          "nip": nip,


          "password": password,


        }),



      );






      print(
        "STATUS LOGIN : ${response.statusCode}",
      );



      print(
        "BODY LOGIN : ${response.body}",
      );






      if(response.statusCode == 200){



        return jsonDecode(
          response.body,
        );



      }





      return null;




    }catch(e){



      print(
        "LOGIN SERVICE ERROR : $e",
      );



      return null;



    }



  }








  Future<bool> updateProfile({


    required String nipLama,


    required String nama,


    required String nipBaru,


    required String email,



  }) async {



    try {



      final response =
      await http.put(



        Uri.parse(
          "$baseUrl/auth/update-profile",
        ),



        headers: {


          "Content-Type":
          "application/json",


        },



        body: jsonEncode({


          "nip_lama": nipLama,


          "nama": nama,


          "nip_baru": nipBaru,


          "email": email,


        }),



      );




      return response.statusCode == 200;



    }catch(e){



      print(
        "UPDATE PROFILE ERROR : $e",
      );



      return false;


    }



  }









  Future<bool> changePassword({


    required String nip,


    required String passwordLama,


    required String passwordBaru,



  }) async {



    try {



      final response =
      await http.put(



        Uri.parse(
          "$baseUrl/auth/change-password",
        ),



        headers: {


          "Content-Type":
          "application/json",


        },



        body: jsonEncode({


          "nip": nip,


          "password_lama": passwordLama,


          "password_baru": passwordBaru,


        }),



      );





      return response.statusCode == 200;



    }catch(e){



      print(
        "CHANGE PASSWORD ERROR : $e",
      );



      return false;



    }



  }



}