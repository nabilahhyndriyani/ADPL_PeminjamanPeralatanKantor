import 'package:flutter/material.dart';
import '../models/alat_model.dart';


class CardAlat extends StatelessWidget {

  final AlatModel alat;
  final VoidCallback onTap;


  const CardAlat({
    super.key,
    required this.alat,
    required this.onTap,
  });



  @override
  Widget build(BuildContext context) {


    return Card(

      margin:
      const EdgeInsets.symmetric(

        horizontal:10,

        vertical:6,

      ),


      elevation:3,


      shape:
      RoundedRectangleBorder(

        borderRadius:
        BorderRadius.circular(15),

      ),



      child:
      ListTile(


        contentPadding:
        const EdgeInsets.all(12),



        leading:
        const CircleAvatar(

          child:
          Icon(
            Icons.inventory,
          ),

        ),




        title:
        Text(

          alat.namaAlat,

          style:
          const TextStyle(

            fontWeight:
            FontWeight.bold,

          ),

        ),




        subtitle:
        Text(

          "Kategori : ${alat.kategori}\n"
          "Stok : ${alat.stok}",

        ),




        trailing:
        const Icon(

          Icons.arrow_forward_ios,

        ),




        onTap:
        onTap,


      ),

    );


  }


}