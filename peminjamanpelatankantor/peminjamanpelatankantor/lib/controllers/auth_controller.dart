import 'package:flutter/material.dart';
import '../services/auth_service.dart';


class AuthController extends ChangeNotifier {

  final AuthService _authService = AuthService();


  Map<String, dynamic>? user;


  bool isLoading = false;



  int get id {
    return int.tryParse(
      user?["id"]?.toString() ?? "0",
    ) ?? 0;
  }



  String get nama {
    return user?["nama"]?.toString() ?? "";
  }



  String get nip {
    return user?["nip"]?.toString() ?? "";
  }



  String get email {
    return user?["email"]?.toString() ?? "";
  }



  String get role {
    return user?["role"]?.toString() ?? "";
  }




  Future<bool> login(
      String nip,
      String password,
      ) async {


    try {


      isLoading = true;

      notifyListeners();



      user = await _authService.login(
        nip,
        password,
      );



      print("USER LOGIN : $user");



      isLoading = false;

      notifyListeners();



      return user != null;



    } catch(e){


      isLoading = false;

      notifyListeners();


      print(
        "LOGIN CONTROLLER ERROR : $e",
      );


      return false;


    }

  }






  Future<bool> updateProfile({

    required String nipLama,

    required String nama,

    required String nipBaru,

    required String email,

  }) async {



    final result =
    await _authService.updateProfile(


      nipLama: nipLama,

      nama: nama,

      nipBaru: nipBaru,

      email: email,


    );



    return result;


  }






  Future<bool> changePassword({

    required String nip,

    required String passwordLama,

    required String passwordBaru,


  }) async {



    final result =
    await _authService.changePassword(


      nip: nip,

      passwordLama: passwordLama,

      passwordBaru: passwordBaru,


    );



    return result;


  }



}