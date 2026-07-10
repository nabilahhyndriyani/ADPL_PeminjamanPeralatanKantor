import 'package:flutter/material.dart';

import '../models/alat_model.dart';
import 'form_peminjaman.dart';


class DetailAlat extends StatelessWidget {

  final AlatModel alat;


  const DetailAlat({
    super.key,
    required this.alat,
  });



  Color statusColor(){

    if(alat.stok > 5){

      return Colors.green;

    }else if(alat.stok > 0){

      return Colors.orange;

    }else{

      return Colors.red;

    }

  }



  String statusText(){

    if(alat.stok > 5){

      return "Tersedia";

    }else if(alat.stok > 0){

      return "Stok Terbatas";

    }else{

      return "Stok Habis";

    }

  }




  Widget infoCard(

    String title,

    String value,

    IconData icon,

    Color color,

  ){

    return Container(

      margin:
      const EdgeInsets.only(
        bottom:15,
      ),

      padding:
      const EdgeInsets.all(18),


      decoration:
      BoxDecoration(

        color:
        Colors.white,


        borderRadius:
        BorderRadius.circular(18),


        boxShadow:[

          BoxShadow(

            color:
            Colors.grey.withOpacity(.15),

            blurRadius:10,

          )

        ],

      ),



      child:Row(

        children:[


          CircleAvatar(

            backgroundColor:
            color.withOpacity(.15),


            child:
            Icon(

              icon,

              color:color,

            ),

          ),



          const SizedBox(
            width:15,
          ),



          Expanded(

            child:Column(

              crossAxisAlignment:
              CrossAxisAlignment.start,


              children:[


                Text(

                  title,

                  style:
                  TextStyle(

                    color:
                    Colors.grey.shade600,

                  ),

                ),



                const SizedBox(
                  height:5,
                ),



                Text(

                  value,

                  style:
                  const TextStyle(

                    fontSize:17,

                    fontWeight:
                    FontWeight.bold,

                  ),

                ),


              ],

            ),

          )

        ],

      ),

    );

  }





  @override
  Widget build(BuildContext context){


    return Scaffold(


      backgroundColor:
      const Color(0xffF8FAFC),



      appBar:
      AppBar(

        backgroundColor:
        const Color(0xff2563EB),


        title:
        const Text(

          "Detail Peralatan",

          style:
          TextStyle(

            color:
            Colors.white,

          ),

        ),

      ),




      body:
      Padding(

        padding:
        const EdgeInsets.all(20),


        child:
        Column(


          children:[



            Container(


              width:
              double.infinity,


              padding:
              const EdgeInsets.all(25),



              decoration:
              BoxDecoration(


                color:
                Colors.white,


                borderRadius:
                BorderRadius.circular(22),


              ),




              child:
              Column(

                children:[



                  const CircleAvatar(

                    radius:45,

                    child:
                    Icon(

                      Icons.inventory_2,

                      size:50,

                    ),

                  ),



                  const SizedBox(
                    height:15,
                  ),



                  Text(

                    alat.namaAlat,

                    style:
                    const TextStyle(

                      fontSize:23,

                      fontWeight:
                      FontWeight.bold,

                    ),

                  ),



                  const SizedBox(
                    height:12,
                  ),




                  Container(

                    padding:
                    const EdgeInsets.symmetric(

                      horizontal:15,

                      vertical:7,

                    ),


                    decoration:
                    BoxDecoration(

                      color:
                      statusColor()
                      .withOpacity(.15),


                      borderRadius:
                      BorderRadius.circular(20),

                    ),


                    child:
                    Text(

                      statusText(),


                      style:
                      TextStyle(

                        color:
                        statusColor(),


                        fontWeight:
                        FontWeight.bold,

                      ),

                    ),

                  )

                ],

              ),

            ),





            const SizedBox(
              height:25,
            ),




            infoCard(

              "Kategori",

              alat.kategori,

              Icons.category,

              Colors.blue,

            ),




            infoCard(

              "Stok",

              alat.stok.toString(),

              Icons.inventory,

              Colors.orange,

            ),




            const Spacer(),




            SizedBox(

              width:
              double.infinity,


              height:
              55,


              child:
              ElevatedButton.icon(


                style:
                ElevatedButton.styleFrom(


                  backgroundColor:
                  const Color(0xff2563EB),


                  shape:
                  RoundedRectangleBorder(

                    borderRadius:
                    BorderRadius.circular(16),

                  ),

                ),




                onPressed:
                alat.stok == 0

                ?

                null

                :

                (){


                  Navigator.push(

                    context,

                    MaterialPageRoute(

                      builder:
                      (context)=>

                      FormPeminjaman(

                        alat:alat,

                      ),

                    ),

                  );


                },



                icon:
                const Icon(

                  Icons.shopping_bag,

                ),



                label:
                const Text(

                  "Pinjam Sekarang",

                  style:
                  TextStyle(

                    fontSize:16,

                  ),

                ),

              ),

            )



          ],

        ),

      ),

    );


  }


}