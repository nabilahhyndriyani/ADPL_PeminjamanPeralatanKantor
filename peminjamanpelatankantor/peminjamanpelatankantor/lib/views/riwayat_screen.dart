import 'package:flutter/material.dart';

import '../services/peminjaman_service.dart';



class RiwayatScreen extends StatefulWidget {


  final int userId;


  const RiwayatScreen({

    super.key,

    required this.userId,

  });



  @override
  State<RiwayatScreen> createState() =>
      _RiwayatScreenState();

}





class _RiwayatScreenState
extends State<RiwayatScreen>{


  List data=[];

  bool loading=true;




  @override
  void initState(){

    super.initState();

    loadData();

  }






  Future<void> loadData() async{


    try{


      final result =
      await PeminjamanService.getPeminjaman();




      setState((){


        data=result.where((item){


          return item["user_id"] ==
              widget.userId;


        }).toList();


        loading=false;


      });



    }catch(e){


      setState((){

        loading=false;

      });


    }


  }







  @override
  Widget build(BuildContext context){


    return Scaffold(


      appBar:AppBar(

        title:
        const Text(
          "Riwayat Peminjaman",
        ),

      ),



      body:

      loading

      ?

      const Center(
        child:
        CircularProgressIndicator(),
      )


      :


      data.isEmpty


      ?

      const Center(

        child:
        Text(
          "Belum ada riwayat",
        ),

      )


      :


      ListView.builder(

        padding:
        const EdgeInsets.all(15),


        itemCount:data.length,


        itemBuilder:(context,index){


          final item=data[index];


          return Card(

            child:ListTile(


              title:
              Text(
                item["nama_alat"] ?? "",
              ),



              subtitle:
              Column(

                crossAxisAlignment:
                CrossAxisAlignment.start,


                children:[


                  Text(
                    "Jumlah : ${item["jumlah_pinjam"]}",
                  ),


                  Text(
                    "Tanggal : ${item["tanggal_pinjam"]}",
                  ),


                  Text(
                    "Status : ${item["status"]}",
                  ),


                ],

              ),


            ),

          );


        },


      ),



    );


  }


}