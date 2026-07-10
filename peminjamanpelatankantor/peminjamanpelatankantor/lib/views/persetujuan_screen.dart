import 'package:flutter/material.dart';

import '../controllers/peminjaman_controller.dart';
import '../models/peminjaman_model.dart';



class PersetujuanScreen extends StatefulWidget {


  const PersetujuanScreen({
    super.key,
  });



  @override
  State<PersetujuanScreen> createState() =>
      _PersetujuanScreenState();


}






class _PersetujuanScreenState
extends State<PersetujuanScreen>{



  final PeminjamanController controller =
      PeminjamanController();





  @override
  void initState(){

    super.initState();

    controller.getRiwayat();

  }








  @override
  Widget build(BuildContext context){



    return Scaffold(


      appBar:AppBar(

        title:
        const Text(
          "Persetujuan Peminjaman",
        ),

      ),





      body:AnimatedBuilder(

        animation:controller,


        builder:(context,child){



          if(controller.isLoading){


            return const Center(

              child:
              CircularProgressIndicator(),

            );


          }






          if(controller.daftarPeminjaman.isEmpty){


            return const Center(

              child:
              Text(
                "Belum ada pengajuan",
              ),

            );


          }







          return ListView.builder(


            padding:
            const EdgeInsets.all(15),



            itemCount:
            controller.daftarPeminjaman.length,



            itemBuilder:(context,index){



              PeminjamanModel data =
              controller.daftarPeminjaman[index];





              return Card(


                child:Padding(

                  padding:
                  const EdgeInsets.all(15),



                  child:Column(


                    crossAxisAlignment:
                    CrossAxisAlignment.start,



                    children:[



                      Text(

                        data.namaAlat,

                        style:
                        const TextStyle(

                          fontSize:18,

                          fontWeight:
                          FontWeight.bold,

                        ),

                      ),





                      Text(

                        "Peminjam : ${data.nama}",

                      ),




                      Text(

                        "NIP : ${data.nip}",

                      ),




                      Text(

                        "Jumlah : ${data.jumlahPinjam}",

                      ),




                      Text(

                        "Tanggal : ${data.tanggalPinjam}",

                      ),





                      Text(

                        "Status : ${data.status}",

                      ),






                      const SizedBox(height:15),






                      Row(

                        children:[



                          Expanded(

                            child:
                            ElevatedButton(

                              style:
                              ElevatedButton.styleFrom(

                                backgroundColor:
                                Colors.green,

                              ),


                              onPressed:(){


                                ScaffoldMessenger.of(context)
                                .showSnackBar(

                                  const SnackBar(

                                    content:
                                    Text(
                                      "Disetujui"
                                    ),

                                  ),

                                );


                              },


                              child:
                              const Text(
                                "Setujui"
                              ),


                            ),

                          ),





                          const SizedBox(width:10),






                          Expanded(

                            child:
                            ElevatedButton(


                              style:
                              ElevatedButton.styleFrom(

                                backgroundColor:
                                Colors.red,

                              ),



                              onPressed:(){


                                ScaffoldMessenger.of(context)
                                .showSnackBar(

                                  const SnackBar(

                                    content:
                                    Text(
                                      "Ditolak"
                                    ),

                                  ),

                                );


                              },



                              child:
                              const Text(
                                "Tolak"
                              ),



                            ),



                          ),



                        ],

                      )



                    ],


                  ),


                ),



              );



            },


          );



        },


      ),



    );



  }



}