import 'package:flutter/material.dart';

import '../services/auth_service.dart';



class EditProfileScreen extends StatefulWidget {


  final String nama;
  final String nip;
  final String email;



  const EditProfileScreen({


    super.key,


    required this.nama,


    required this.nip,


    required this.email,


  });





  @override
  State<EditProfileScreen> createState() =>
      _EditProfileScreenState();



}






class _EditProfileScreenState
    extends State<EditProfileScreen> {



  final AuthService service =
      AuthService();




  late TextEditingController namaController;

  late TextEditingController nipController;

  late TextEditingController emailController;




  bool loading = false;






  @override
  void initState(){


    super.initState();



    namaController =
        TextEditingController(
          text: widget.nama,
        );



    nipController =
        TextEditingController(
          text: widget.nip,
        );



    emailController =
        TextEditingController(
          text: widget.email,
        );



  }









  Future<void> updateProfile() async {



    setState((){


      loading = true;


    });





    bool berhasil =

    await service.updateProfile(



      nipLama:
      widget.nip,



      nama:
      namaController.text,



      nipBaru:
      nipController.text,



      email:
      emailController.text,



    );






    setState((){


      loading = false;


    });







    ScaffoldMessenger.of(context)
    .showSnackBar(



      SnackBar(



        content:
        Text(



          berhasil

          ?

          "Profil berhasil diperbarui"

          :

          "Gagal memperbarui profil",



        ),



      ),



    );







    if(berhasil){


      Navigator.pop(context);


    }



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



        centerTitle:true,



        title:
        const Text(



          "Edit Profil",



          style:
          TextStyle(



            color:
            Colors.white,



          ),



        ),



      ),








      body:
      SingleChildScrollView(



        padding:
        const EdgeInsets.all(20),




        child:
        Column(



          children:[






            TextField(


              controller:
              namaController,


              decoration:
              InputDecoration(



                labelText:
                "Nama",



                prefixIcon:
                const Icon(
                  Icons.person,
                ),



                border:
                OutlineInputBorder(


                  borderRadius:
                  BorderRadius.circular(15),


                ),



              ),



            ),






            const SizedBox(
              height:15,
            ),







            TextField(


              controller:
              nipController,


              decoration:
              InputDecoration(



                labelText:
                "NIP",



                prefixIcon:
                const Icon(
                  Icons.badge,
                ),



                border:
                OutlineInputBorder(


                  borderRadius:
                  BorderRadius.circular(15),


                ),



              ),



            ),







            const SizedBox(
              height:15,
            ),







            TextField(


              controller:
              emailController,


              decoration:
              InputDecoration(



                labelText:
                "Email",



                prefixIcon:
                const Icon(
                  Icons.email,
                ),



                border:
                OutlineInputBorder(


                  borderRadius:
                  BorderRadius.circular(15),


                ),



              ),



            ),







            const SizedBox(
              height:25,
            ),








            SizedBox(


              width:
              double.infinity,


              height:
              50,



              child:
              ElevatedButton(



                style:
                ElevatedButton.styleFrom(



                  backgroundColor:
                  const Color(0xff2563EB),



                ),





                onPressed:
                loading

                ?

                null

                :

                updateProfile,






                child:

                loading


                ?


                const CircularProgressIndicator(
                  color: Colors.white,
                )



                :


                const Text(



                  "SIMPAN",



                  style:
                  TextStyle(



                    color:
                    Colors.white,



                    fontWeight:
                    FontWeight.bold,



                  ),



                ),





              ),



            ),




          ],



        ),



      ),





    );



  }

  @override
  void dispose(){



    namaController.dispose();

    nipController.dispose();

    emailController.dispose();



    super.dispose();



  }




}