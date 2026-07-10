import 'package:flutter/material.dart';

import '../models/peminjaman_model.dart';
import '../services/peminjaman_service.dart';



class PeminjamanController extends ChangeNotifier {


  List<PeminjamanModel> daftarPeminjaman = [];


  bool isLoading = false;


  String errorMessage = "";







  Future<void> getRiwayat() async {


    try{


      isLoading=true;

      errorMessage="";

      notifyListeners();




      final response =

      await PeminjamanService.getPeminjaman();





      daftarPeminjaman =

      response.map((item){


        return PeminjamanModel.fromJson(
            item
        );


      }).toList();




    }catch(e){


      errorMessage =
          e.toString();


      daftarPeminjaman=[];


    }




    finally{


      isLoading=false;


      notifyListeners();


    }



  }






  Future<void> refresh() async{


    await getRiwayat();


  }





}