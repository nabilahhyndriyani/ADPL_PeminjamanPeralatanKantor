import 'package:flutter/material.dart';



class PengajuanPeminjamanScreen extends StatefulWidget {


  final String namaBarang;



  const PengajuanPeminjamanScreen({

    super.key,

    required this.namaBarang,

  });



  @override
  State<PengajuanPeminjamanScreen> createState() =>
      _PengajuanPeminjamanScreenState();


}





class _PengajuanPeminjamanScreenState
    extends State<PengajuanPeminjamanScreen>{



  final jumlahController =
  TextEditingController();


  final keperluanController =
  TextEditingController();



  DateTime? tanggalPinjam;




  void pilihTanggal() async {


    final tanggal =
    await showDatePicker(


      context: context,


      firstDate:
      DateTime.now(),


      lastDate:
      DateTime(2030),


      initialDate:
      DateTime.now(),


    );



    if(tanggal != null){


      setState(() {

        tanggalPinjam =
        tanggal;

      });


    }


  }







  @override
  Widget build(BuildContext context){


    return Scaffold(



      backgroundColor:
      const Color(0xffF8FAFC),




      appBar: AppBar(


        backgroundColor:
        const Color(0xff2563EB),


        title:
        const Text(

          "Pengajuan Peminjaman",

          style:
          TextStyle(

            color: Colors.white,

          ),

        ),


        centerTitle:true,


      ),






      body:
      Padding(



        padding:
        const EdgeInsets.all(20),




        child:
        Column(


          children: [



            Text(


              widget.namaBarang,


              style:
              const TextStyle(


                fontSize:22,


                fontWeight:
                FontWeight.bold,


              ),


            ),





            const SizedBox(height:25),





            TextField(


              controller:
              jumlahController,


              keyboardType:
              TextInputType.number,



              decoration:
              const InputDecoration(


                labelText:
                "Jumlah Pinjam",


                border:
                OutlineInputBorder(),


                prefixIcon:
                Icon(Icons.numbers),


              ),


            ),






            const SizedBox(height:20),





            TextField(


              controller:
              keperluanController,


              maxLines:3,



              decoration:
              const InputDecoration(


                labelText:
                "Keperluan Peminjaman",


                border:
                OutlineInputBorder(),


                prefixIcon:
                Icon(Icons.description),


              ),


            ),





            const SizedBox(height:20),





            SizedBox(


              width:
              double.infinity,



              child:
              ElevatedButton.icon(



                icon:
                const Icon(Icons.calendar_month),



                label:
                Text(


                  tanggalPinjam == null

                  ? "Pilih Tanggal Pinjam"

                  :

                  "${tanggalPinjam!.day}-${tanggalPinjam!.month}-${tanggalPinjam!.year}",



                ),




                onPressed:
                pilihTanggal,



              ),


            ),






            const SizedBox(height:30),





            SizedBox(


              width:
              double.infinity,


              height:
              50,



              child:
              ElevatedButton(



                onPressed:(){



                  if(
                  jumlahController.text.isEmpty ||
                  keperluanController.text.isEmpty ||
                  tanggalPinjam == null
                  ){


                    ScaffoldMessenger.of(context)
                    .showSnackBar(


                      const SnackBar(


                        content:
                        Text(
                          "Data belum lengkap"
                        ),


                      ),


                    );


                    return;


                  }





                  ScaffoldMessenger.of(context)
                  .showSnackBar(



                    const SnackBar(


                      content:
                      Text(
                        "Pengajuan berhasil dikirim"
                      ),


                    ),


                  );



                  Navigator.pop(context);



                },




                child:
                const Text(

                  "Ajukan Sekarang",

                ),



              ),


            )



          ],


        ),


      ),


    );


  }



}