import 'package:flutter/material.dart';


class WelcomeCard extends StatelessWidget {


  final String nama;



  const WelcomeCard({

    super.key,

    required this.nama,

  });



  @override

  Widget build(BuildContext context) {


    return Card(


      elevation: 3,


      shape: RoundedRectangleBorder(

        borderRadius: BorderRadius.circular(20),

      ),



      child: Padding(


        padding: const EdgeInsets.all(20),



        child: Column(


          crossAxisAlignment: CrossAxisAlignment.start,



          children: [



            const Text(


              "👋 Selamat Datang,",


              style: TextStyle(


                fontSize:18,

                fontWeight:FontWeight.bold,


              ),


            ),




            const SizedBox(height:8),




            Text(


              nama,


              style: const TextStyle(


                fontSize:24,

                fontWeight:FontWeight.bold,


              ),


            ),




            const SizedBox(height:10),




            const Text(


              "Silakan pilih menu yang ingin digunakan.",


            ),



          ],


        ),


      ),


    );


  }


}