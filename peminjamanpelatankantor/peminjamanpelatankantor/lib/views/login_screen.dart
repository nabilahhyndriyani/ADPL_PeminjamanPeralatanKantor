import 'package:flutter/material.dart';

import '../controllers/auth_controller.dart';

import 'dashboard_admin.dart';
import 'dashboard_karyawan.dart';


class LoginScreen extends StatefulWidget {

  const LoginScreen({
    super.key,
  });


  @override
  State<LoginScreen> createState() =>
      _LoginScreenState();

}



class _LoginScreenState extends State<LoginScreen> {


  final TextEditingController nipController =
      TextEditingController();


  final TextEditingController passwordController =
      TextEditingController();



  final AuthController authController =
      AuthController();



  bool isHidden = true;

  bool isLoading = false;



  @override
  Widget build(BuildContext context) {


    return Scaffold(

      body: Container(

        width: double.infinity,


        decoration: const BoxDecoration(

          gradient: LinearGradient(

            colors: [

              Color(0xff2563EB),

              Color(0xff3B82F6),

            ],

            begin: Alignment.topLeft,

            end: Alignment.bottomRight,

          ),

        ),



        child: SafeArea(

          child: Center(


            child: SingleChildScrollView(


              padding:
              const EdgeInsets.all(24),



              child: Container(


                padding:
                const EdgeInsets.all(25),



                decoration: BoxDecoration(


                  color: Colors.white,


                  borderRadius:
                  BorderRadius.circular(25),


                  boxShadow: const [


                    BoxShadow(

                      color: Colors.black12,

                      blurRadius: 20,

                      offset: Offset(0,10),

                    )

                  ],


                ),




                child: Column(


                  mainAxisSize:
                  MainAxisSize.min,



                  children: [



                    const CircleAvatar(

                      radius:45,


                      backgroundColor:
                      Color(0xff2563EB),


                      child: Icon(

                        Icons.inventory_2,

                        color: Colors.white,

                        size:45,

                      ),


                    ),




                    const SizedBox(height:20),



                    const Text(

                      "Sistem Peminjaman",

                      style: TextStyle(

                        fontSize:24,

                        fontWeight:
                        FontWeight.bold,

                      ),

                    ),




                    const SizedBox(height:30),




                    TextField(

                      controller:
                      nipController,


                      decoration: InputDecoration(


                        hintText:
                        "Masukkan NIP",



                        prefixIcon:
                        const Icon(Icons.badge),



                        border:
                        OutlineInputBorder(


                          borderRadius:
                          BorderRadius.circular(15),


                        ),


                      ),


                    ),




                    const SizedBox(height:20),




                    TextField(

                      controller:
                      passwordController,


                      obscureText:
                      isHidden,


                      decoration: InputDecoration(


                        hintText:
                        "Masukkan Password",



                        prefixIcon:
                        const Icon(Icons.lock),




                        suffixIcon:
                        IconButton(


                          icon: Icon(

                            isHidden

                            ? Icons.visibility_off

                            : Icons.visibility,

                          ),



                          onPressed: (){


                            setState((){


                              isHidden =
                              !isHidden;


                            });


                          },


                        ),



                        border:
                        OutlineInputBorder(


                          borderRadius:
                          BorderRadius.circular(15),


                        ),


                      ),


                    ),




                    const SizedBox(height:25),



                    SizedBox(


                      width:
                      double.infinity,


                      height:55,



                      child: ElevatedButton(



                        onPressed:
                        isLoading

                        ? null

                        : () async {


                          setState((){

                            isLoading = true;

                          });


                          bool success =

                          await authController.login(

                            nipController.text.trim(),

                            passwordController.text.trim(),

                          );



                          setState((){

                            isLoading = false;

                          });



                          if(success){


                            if(authController.role == "admin"){



                              Navigator.pushReplacement(

                                context,

                                MaterialPageRoute(

                                  builder: (_) => DashboardAdmin(


                                    id: authController.id,


                                    nama:
                                    authController.nama,


                                    nip:
                                    authController.nip,


                                    email:
                                    authController.email,


                                  ),

                                ),

                              );

                            }


                            else {



                              Navigator.pushReplacement(

                                context,

                                MaterialPageRoute(

                                  builder: (_) => DashboardKaryawan(


                                    id: authController.id,


                                    nama:
                                    authController.nama,


                                    nip:
                                    authController.nip,


                                    email:
                                    authController.email,


                                  ),

                                ),

                              );


                            }



                          }
                          else {


                            ScaffoldMessenger.of(context)
                            .showSnackBar(


                              const SnackBar(


                                content:
                                Text(
                                  "Login gagal"
                                ),


                              ),


                            );


                          }



                        },



                        style:
                        ElevatedButton.styleFrom(


                          backgroundColor:
                          const Color(0xff2563EB),


                          shape:
                          RoundedRectangleBorder(


                            borderRadius:
                            BorderRadius.circular(15),


                          ),


                        ),




                        child:

                        isLoading


                        ? const CircularProgressIndicator(

                          color: Colors.white,

                        )


                        : const Text(


                          "LOGIN",


                          style: TextStyle(


                            color: Colors.white,


                            fontWeight:
                            FontWeight.bold,


                            fontSize:16,


                          ),


                        ),



                      ),


                    ),



                  ],


                ),


              ),


            ),


          ),


        ),


      ),


    );


  }




  @override
  void dispose(){


    nipController.dispose();


    passwordController.dispose();



    super.dispose();


  }


}