import 'package:flutter/material.dart';

import '../controllers/auth_controller.dart';


class UbahPasswordScreen extends StatefulWidget {


  final String nip;


  const UbahPasswordScreen({

    super.key,

    required this.nip,

  });



  @override
  State<UbahPasswordScreen> createState() =>
      _UbahPasswordScreenState();

}



class _UbahPasswordScreenState
    extends State<UbahPasswordScreen> {



  final AuthController controller =
      AuthController();



  final passwordLama =
      TextEditingController();


  final passwordBaru =
      TextEditingController();


  final konfirmasi =
      TextEditingController();



  bool loading = false;




  Future<void> simpan() async {


    if(passwordLama.text.isEmpty ||
       passwordBaru.text.isEmpty ||
       konfirmasi.text.isEmpty){


      ScaffoldMessenger.of(context)
      .showSnackBar(

        const SnackBar(

          content:
          Text(
            "Semua field wajib diisi",
          ),

        ),

      );


      return;

    }





    if(passwordBaru.text != konfirmasi.text){


      ScaffoldMessenger.of(context)
      .showSnackBar(

        const SnackBar(

          content:
          Text(
            "Konfirmasi password tidak sama",
          ),

        ),

      );


      return;


    }





    setState((){

      loading=true;

    });




    bool berhasil =
    await controller.changePassword(


      nip: widget.nip,


      passwordLama:
      passwordLama.text.trim(),


      passwordBaru:
      passwordBaru.text.trim(),


    );




    setState((){

      loading=false;

    });





    if(berhasil){


      ScaffoldMessenger.of(context)
      .showSnackBar(

        const SnackBar(

          content:
          Text(
            "Password berhasil diubah",
          ),

        ),

      );


      Navigator.pop(context);



    }else{


      ScaffoldMessenger.of(context)
      .showSnackBar(

        const SnackBar(

          content:
          Text(
            "Password lama salah",
          ),

        ),

      );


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


        centerTitle:true,


        title:
        const Text(

          "Ubah Password",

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



            TextField(

              controller:
              passwordLama,


              obscureText:true,


              decoration:
              const InputDecoration(

                labelText:
                "Password Lama",

                border:
                OutlineInputBorder(),

                prefixIcon:
                Icon(Icons.lock),

              ),

            ),





            const SizedBox(height:20),





            TextField(

              controller:
              passwordBaru,


              obscureText:true,


              decoration:
              const InputDecoration(

                labelText:
                "Password Baru",

                border:
                OutlineInputBorder(),

                prefixIcon:
                Icon(Icons.lock_open),

              ),

            ),





            const SizedBox(height:20),





            TextField(

              controller:
              konfirmasi,


              obscureText:true,


              decoration:
              const InputDecoration(

                labelText:
                "Konfirmasi Password",

                border:
                OutlineInputBorder(),

                prefixIcon:
                Icon(Icons.lock_reset),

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


                style:
                ElevatedButton.styleFrom(

                  backgroundColor:
                  const Color(0xff2563EB),

                ),



                onPressed:
                loading
                ? null
                : simpan,



                child:

                loading

                ?

                const CircularProgressIndicator(

                  color:
                  Colors.white,

                )


                :

                const Text(

                  "Simpan",

                  style:
                  TextStyle(

                    color:
                    Colors.white,

                  ),

                ),



              ),

            )



          ],


        ),


      ),


    );


  }





  @override
  void dispose(){


    passwordLama.dispose();

    passwordBaru.dispose();

    konfirmasi.dispose();


    super.dispose();

  }


}