import 'package:flutter/material.dart';
import '../services/peminjaman_service.dart';



class PengajuanAdmin extends StatefulWidget {


  final int adminId;



  const PengajuanAdmin({

    super.key,

    required this.adminId,

  });




  @override
  State<PengajuanAdmin> createState()
      => _PengajuanAdminState();


}






class _PengajuanAdminState
    extends State<PengajuanAdmin> {



  final PeminjamanService peminjamanService =
      PeminjamanService();




  List data = [];



  bool loading = true;





  @override
  void initState(){

    super.initState();

    getData();

  }







  Future<void> getData() async{


    setState((){

      loading = true;

    });



    final result =
    await PeminjamanService.getPeminjaman();




    setState((){


      data = result;

      loading = false;


    });



  }







  Future<void> ubahStatus(

      int id,

      String status

      ) async {



    bool berhasil =

    await peminjamanService.updateStatus(

      id: id,

      status: status,

    );




    if(berhasil){


      ScaffoldMessenger.of(context)
          .showSnackBar(

        SnackBar(

          content:

          Text(

            "Pengajuan $status",

          ),

        ),

      );



      getData();



    }else{


      ScaffoldMessenger.of(context)
          .showSnackBar(

        const SnackBar(

          content:

          Text(

            "Gagal mengubah status",

          ),

        ),

      );


    }


  }









  @override
  Widget build(BuildContext context){



    return Scaffold(



      appBar: AppBar(

        title:

        const Text(

          "Pengajuan Peminjaman",

        ),

      ),





      body:

      loading ?


      const Center(

        child:

        CircularProgressIndicator(),

      )

          :


      data.isEmpty ?


      const Center(

        child:

        Text(

          "Belum ada pengajuan",

        ),

      )

          :



      RefreshIndicator(


        onRefresh: getData,



        child:

        ListView.builder(



          padding:

          const EdgeInsets.all(12),



          itemCount:

          data.length,



          itemBuilder:

              (context,index){



            final item =

            data[index];





            return Card(



              elevation:4,



              margin:

              const EdgeInsets.only(

                bottom:15,

              ),




              child:

              Padding(



                padding:

                const EdgeInsets.all(15),




                child:

                Column(



                  crossAxisAlignment:

                  CrossAxisAlignment.start,



                  children: [





                    Text(

                      "Nama : ${item["nama"] ?? "-"}",

                      style:

                      const TextStyle(

                        fontSize:16,

                      ),

                    ),





                    Text(

                      "NIP : ${item["nip"] ?? "-"}",

                    ),





                    Text(

                      "Alat : ${item["nama_alat"] ?? "-"}",

                    ),




                    Text(

                      "Kategori : ${item["kategori"] ?? "-"}",

                    ),




                    Text(

                      "Jumlah : ${item["jumlah_pinjam"]}",

                    ),





                    Text(

                      "Tanggal : ${item["tanggal_pinjam"]}",

                    ),




                    Text(

                      "Status : ${item["status"]}",

                    ),





                    const SizedBox(

                      height:15,

                    ),





                    Row(



                      children: [



                        Expanded(



                          child:

                          ElevatedButton(



                            style:

                            ElevatedButton.styleFrom(


                              backgroundColor:

                              Colors.green,


                            ),




                            onPressed:(){


                              ubahStatus(

                                item["id"],

                                "Disetujui",

                              );


                            },




                            child:

                            const Text(

                              "Terima",

                              style:

                              TextStyle(

                                color:

                                Colors.white,

                              ),

                            ),



                          ),



                        ),






                        const SizedBox(

                          width:10,

                        ),






                        Expanded(



                          child:

                          ElevatedButton(



                            style:

                            ElevatedButton.styleFrom(



                              backgroundColor:

                              Colors.red,



                            ),




                            onPressed:(){


                              ubahStatus(

                                item["id"],

                                "Ditolak",

                              );


                            },





                            child:

                            const Text(

                              "Tolak",

                              style:

                              TextStyle(

                                color:

                                Colors.white,

                              ),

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


        ),



      ),



    );


  }



}