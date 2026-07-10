import 'package:flutter/material.dart';

import '../screen/edit_profile_screen.dart';
import '../screen/ubah_password_screen.dart';



class ProfileScreen extends StatelessWidget {


  final String nama;

  final String nip;

  final String email;



  const ProfileScreen({

    super.key,

    required this.nama,

    required this.nip,

    required this.email,

  });




  @override
  Widget build(BuildContext context) {


    return Scaffold(


      backgroundColor:
      const Color(0xffF8FAFC),




      appBar: AppBar(


        backgroundColor:
        const Color(0xff2563EB),


        centerTitle:true,


        title:
        const Text(

          "Profil Saya",

          style:TextStyle(

            color:Colors.white,

            fontWeight:
            FontWeight.bold,

          ),

        ),


      ),






      body:SingleChildScrollView(



        padding:
        const EdgeInsets.all(20),



        child:Column(



          children:[





            const CircleAvatar(


              radius:50,


              backgroundColor:
              Color(0xff2563EB),



              child:
              Icon(

                Icons.person,

                color:
                Colors.white,

                size:60,

              ),



            ),






            const SizedBox(
              height:15,
            ),





            Text(


              nama.isEmpty
              ?
              "User"
              :
              nama,



              style:
              const TextStyle(



                fontSize:23,


                fontWeight:
                FontWeight.bold,


              ),


            ),






            const SizedBox(
              height:25,
            ),





            Card(


              elevation:3,


              shape:
              RoundedRectangleBorder(

                borderRadius:
                BorderRadius.circular(15),

              ),




              child:
              Padding(



                padding:
                const EdgeInsets.all(18),




                child:
                Column(



                  crossAxisAlignment:
                  CrossAxisAlignment.start,



                  children:[





                    const Row(


                      children:[



                        Icon(

                          Icons.account_circle,

                          color:
                          Color(0xff2563EB),

                        ),




                        SizedBox(
                          width:8,
                        ),




                        Text(

                          "Informasi Akun",

                          style:
                          TextStyle(

                            fontSize:18,

                            fontWeight:
                            FontWeight.bold,

                          ),

                        ),



                      ],


                    ),





                    const Divider(),





                    ListTile(


                      leading:
                      const Icon(
                        Icons.person,
                      ),



                      title:
                      const Text(
                        "Nama",
                      ),



                      subtitle:
                      Text(
                        nama,
                      ),


                    ),






                    ListTile(


                      leading:
                      const Icon(
                        Icons.badge,
                      ),



                      title:
                      const Text(
                        "NIP",
                      ),



                      subtitle:
                      Text(
                        nip,
                      ),


                    ),






                    ListTile(


                      leading:
                      const Icon(
                        Icons.email,
                      ),



                      title:
                      const Text(
                        "Email",
                      ),



                      subtitle:
                      Text(
                        email,
                      ),


                    ),




                  ],


                ),


              ),



            ),






            const SizedBox(
              height:20,
            ),






            SizedBox(



              width:
              double.infinity,



              height:
              50,



              child:
              ElevatedButton.icon(



                style:
                ElevatedButton.styleFrom(



                  backgroundColor:
                  const Color(0xff2563EB),


                ),




                icon:
                const Icon(

                  Icons.edit,

                  color:
                  Colors.white,

                ),





                label:
                const Text(



                  "Edit Profil",



                  style:
                  TextStyle(

                    color:
                    Colors.white,

                  ),


                ),





                onPressed:(){



                  Navigator.push(



                    context,



                    MaterialPageRoute(



                      builder:(_)=>

                      EditProfileScreen(


                        nama:nama,


                        nip:nip,


                        email:email,


                      ),



                    ),



                  );



                },


              ),



            ),






            const SizedBox(
              height:15,
            ),






            SizedBox(



              width:
              double.infinity,



              height:
              50,



              child:
              ElevatedButton.icon(



                style:
                ElevatedButton.styleFrom(



                  backgroundColor:
                  Colors.orange,


                ),




                icon:
                const Icon(

                  Icons.lock,

                  color:
                  Colors.white,

                ),




                label:
                const Text(



                  "Ubah Password",



                  style:
                  TextStyle(

                    color:
                    Colors.white,

                  ),


                ),




                onPressed:(){



                  Navigator.push(



                    context,



                    MaterialPageRoute(



                      builder:(_)=>

                      UbahPasswordScreen(


                        nip:nip,


                      ),



                    ),



                  );



                },



              ),



            ),



          ],



        ),



      ),



    );


  }



}