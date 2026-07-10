import 'package:flutter/material.dart';

class InformasiPeralatanScreen extends StatelessWidget {

  const InformasiPeralatanScreen({
    super.key,
  });


  @override
  Widget build(BuildContext context){

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          "Informasi Peralatan",
        ),

        backgroundColor:
        const Color(0xff2563EB),

        foregroundColor:
        Colors.white,

      ),



      body: ListView(

        padding:
        const EdgeInsets.all(20),


        children: [


          Card(

            child: ListTile(

              leading:
              const Icon(Icons.computer),


              title:
              const Text(
                "Laptop",
              ),


              subtitle:
              const Text(
                "Tersedia untuk peminjaman",
              ),

            ),

          ),



          Card(

            child: ListTile(

              leading:
              const Icon(Icons.print),


              title:
              const Text(
                "Printer",
              ),


              subtitle:
              const Text(
                "Peralatan kantor",
              ),

            ),

          ),


        ],

      ),

    );

  }

}