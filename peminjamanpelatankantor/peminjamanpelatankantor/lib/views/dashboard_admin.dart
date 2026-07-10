import 'package:flutter/material.dart';

import '../services/peminjaman_service.dart';
import '../services/pdf_service.dart';

import 'pengajuan_admin.dart';
// import 'data_alat_admin.dart';
// import 'data_karyawan_admin.dart';



class DashboardAdmin extends StatefulWidget {


  final int id;

  final String nama;

  final String nip;

  final String email;



  const DashboardAdmin({

    super.key,

    required this.id,

    required this.nama,

    required this.nip,

    required this.email,

  });



  @override
  State<DashboardAdmin> createState() =>
      _DashboardAdminState();

}





class _DashboardAdminState
extends State<DashboardAdmin>{



  bool loadingPdf = false;



  final namaController =
  TextEditingController();



  final nipController =
  TextEditingController();



  final emailController =
  TextEditingController();



  final passwordController =
  TextEditingController();






  @override
  void initState(){


    super.initState();



    namaController.text =
        widget.nama;



    nipController.text =
        widget.nip;



    emailController.text =
        widget.email;



  }






  @override
  void dispose(){


    namaController.dispose();

    nipController.dispose();

    emailController.dispose();

    passwordController.dispose();



    super.dispose();


  }








  // ============================
  // PDF
  // ============================


  Future<void> cetakPdf() async {



    try{



      setState((){


        loadingPdf=true;


      });




      final data =
      await PeminjamanService
          .getPeminjaman();





      await PdfService
          .generateLaporan(data);





      if(!mounted)return;



      ScaffoldMessenger.of(context)
          .showSnackBar(



        const SnackBar(

          content:
          Text(
              "PDF berhasil dibuat"
          ),

        ),


      );





    }catch(e){



      ScaffoldMessenger.of(context)
          .showSnackBar(



        SnackBar(

          content:
          Text(
              "Gagal membuat PDF : $e"
          ),

        ),


      );



    }finally{



      setState((){


        loadingPdf=false;


      });



    }



  }









  // ============================
  // LOGOUT
  // ============================


  void logout(){



    showDialog(



      context:context,



      builder:(context){


        return AlertDialog(



          title:
          const Text(
              "Logout"
          ),



          content:
          const Text(
              "Apakah yakin ingin keluar?"
          ),




          actions:[




            TextButton(



              onPressed:(){


                Navigator.pop(context);


              },



              child:
              const Text(
                  "Batal"
              ),


            ),





            ElevatedButton(



              onPressed:(){


                Navigator
                .pushNamedAndRemoveUntil(


                  context,


                  "/login",


                  (route)=>false,


                );


              },



              child:
              const Text(
                  "Logout"
              ),



            )




          ],



        );



      },


    );



  }








  // ============================
  // PROFILE ADMIN
  // ============================


  void showProfile(){


    passwordController.clear();



    showDialog(



      context:context,



      builder:(context){



        return AlertDialog(



          shape:
          RoundedRectangleBorder(

            borderRadius:
            BorderRadius.circular(20),

          ),




          title:
          const Text(
              "Edit Profil Admin"
          ),





          content:
          SingleChildScrollView(



            child:
            Column(



              mainAxisSize:
              MainAxisSize.min,



              children:[



                TextField(

                  controller:
                  namaController,


                  decoration:
                  const InputDecoration(

                    labelText:
                    "Nama Admin",

                    prefixIcon:
                    Icon(Icons.person),

                  ),

                ),




                TextField(

                  controller:
                  nipController,


                  decoration:
                  const InputDecoration(

                    labelText:
                    "NIP",

                    prefixIcon:
                    Icon(Icons.badge),

                  ),

                ),





                TextField(

                  controller:
                  emailController,


                  decoration:
                  const InputDecoration(

                    labelText:
                    "Email",

                    prefixIcon:
                    Icon(Icons.email),

                  ),

                ),





                TextField(

                  controller:
                  passwordController,


                  obscureText:true,


                  decoration:
                  const InputDecoration(

                    labelText:
                    "Password Baru",

                    prefixIcon:
                    Icon(Icons.lock),

                  ),

                ),



              ],



            ),



          ),






          actions:[



            TextButton(



              onPressed:(){

                Navigator.pop(context);


              },



              child:
              const Text(
                  "Batal"
              ),



            ),





            ElevatedButton(



              onPressed:(){



                Navigator.pop(context);



                ScaffoldMessenger.of(context)
                    .showSnackBar(



                  const SnackBar(



                    content:
                    Text(
                        "Profil disimpan"
                    ),


                  ),


                );



              },



              child:
              const Text(
                  "Simpan"
              ),



            ),



          ],



        );



      },



    );



  }
    // ============================
  // MENU CARD
  // ============================


  Widget menuCard({

    required IconData icon,

    required String title,

    required String subtitle,

    required VoidCallback onTap,

  }){


    return InkWell(


      onTap:onTap,


      borderRadius:
      BorderRadius.circular(20),



      child:
      Container(



        padding:
        const EdgeInsets.all(18),



        decoration:
        BoxDecoration(


          color:
          Colors.white,


          borderRadius:
          BorderRadius.circular(20),


          boxShadow:[


            BoxShadow(


              color:
              Colors.black12,


              blurRadius:
              10,


            )


          ],


        ),




        child:
        Column(



          crossAxisAlignment:
          CrossAxisAlignment.start,



          children:[



            CircleAvatar(


              backgroundColor:
              Colors.blue.shade100,


              child:
              Icon(

                icon,

                color:
                Colors.blue,

              ),


            ),





            const SizedBox(
              height:15,
            ),





            Text(


              title,


              style:
              const TextStyle(


                fontSize:17,


                fontWeight:
                FontWeight.bold,


              ),


            ),





            const SizedBox(
              height:5,
            ),





            Text(


              subtitle,


              style:
              const TextStyle(


                color:
                Colors.grey,


              ),


            ),





            const Spacer(),






            const Align(


              alignment:
              Alignment.bottomRight,


              child:
              Icon(


                Icons.arrow_forward,


                color:
                Colors.blue,


              ),


            )



          ],



        ),



      ),



    );


  }












  @override
  Widget build(BuildContext context){



    return Scaffold(



      backgroundColor:
      Colors.grey.shade100,





      appBar:
      AppBar(



        backgroundColor:
        Colors.blue,



        centerTitle:true,



        title:
        const Text(


          "Dashboard Admin",


          style:
          TextStyle(


            color:
            Colors.white,


            fontWeight:
            FontWeight.bold,


          ),


        ),





        actions:[



          IconButton(



            icon:
            const Icon(


              Icons.person,


              color:
              Colors.white,


            ),



            onPressed:
            showProfile,



          ),





          IconButton(



            icon:
            const Icon(


              Icons.logout,


              color:
              Colors.white,


            ),



            onPressed:
            logout,



          ),



        ],



      ),









      body:
      SingleChildScrollView(



        padding:
        const EdgeInsets.all(20),



        child:
        Column(



          crossAxisAlignment:
          CrossAxisAlignment.start,



          children:[





            // ======================
            // WELCOME
            // ======================



            Container(



              width:
              double.infinity,



              padding:
              const EdgeInsets.all(25),





              decoration:
              BoxDecoration(



                gradient:
                const LinearGradient(



                  colors:[



                    Colors.blue,


                    Colors.indigo,


                  ],



                ),




                borderRadius:
                BorderRadius.circular(25),



              ),




              child:
              Column(



                crossAxisAlignment:
                CrossAxisAlignment.start,



                children:[



                  const Text(



                    "Selamat Datang Admin 👋",



                    style:
                    TextStyle(


                      color:
                      Colors.white70,


                    ),


                  ),





                  const SizedBox(
                    height:10,
                  ),





                  Text(


                    widget.nama,


                    style:
                    const TextStyle(


                      color:
                      Colors.white,


                      fontSize:28,


                      fontWeight:
                      FontWeight.bold,


                    ),


                  ),





                  const SizedBox(
                    height:5,
                  ),






                  const Text(


                    "Kelola sistem peminjaman alat",


                    style:
                    TextStyle(


                      color:
                      Colors.white70,


                    ),


                  ),



                ],



              ),



            ),









            const SizedBox(
              height:30,
            ),








            const Text(



              "Informasi Admin",



              style:
              TextStyle(



                fontSize:22,



                fontWeight:
                FontWeight.bold,



              ),



            ),






            const SizedBox(
              height:15,
            ),






            Container(



              width:
              double.infinity,



              padding:
              const EdgeInsets.all(20),




              decoration:
              BoxDecoration(



                color:
                Colors.white,



                borderRadius:
                BorderRadius.circular(20),



              ),






              child:
              Column(



                crossAxisAlignment:
                CrossAxisAlignment.start,



                children:[



                  Text(
                    "Nama : ${widget.nama}"
                  ),



                  Text(
                    "NIP : ${widget.nip}"
                  ),



                  Text(
                    "Email : ${widget.email}"
                  ),



                ],



              ),



            ),









            const SizedBox(
              height:30,
            ),







            const Text(



              "Menu Admin",



              style:
              TextStyle(



                fontSize:22,



                fontWeight:
                FontWeight.bold,



              ),



            ),





            const SizedBox(
              height:15,
            ),









            GridView.count(



              shrinkWrap:true,



              physics:
              const NeverScrollableScrollPhysics(),



              crossAxisCount:2,



              crossAxisSpacing:15,



              mainAxisSpacing:15,





              children:[







                menuCard(



                  icon:
                  Icons.assignment,



                  title:
                  "Pengajuan",



                  subtitle:
                  "Kelola pengajuan",




                  onTap:(){


                    Navigator.push(



                      context,



                      MaterialPageRoute(



                        builder:(context)=>

                        PengajuanAdmin(



                          adminId:
                          widget.id,


                        ),



                      ),



                    );



                  },



                ),







                menuCard(



                  icon:
                  Icons.inventory,



                  title:
                  "Data Alat",



                  subtitle:
                  "Kelola alat",




                  onTap:(){



                    ScaffoldMessenger.of(context)
                    .showSnackBar(



                      const SnackBar(



                        content:
                        Text(
                          "Data Alat Admin belum dibuat"
                        ),



                      ),



                    );


                  },



                ),







                menuCard(



                  icon:
                  Icons.people,



                  title:
                  "Karyawan",



                  subtitle:
                  "Kelola user",




                  onTap:(){



                    ScaffoldMessenger.of(context)
                    .showSnackBar(



                      const SnackBar(



                        content:
                        Text(
                          "Data Karyawan Admin belum dibuat"
                        ),



                      ),



                    );



                  },



                ),







                menuCard(



                  icon:
                  Icons.picture_as_pdf,



                  title:
                  "PDF",



                  subtitle:


                  loadingPdf


                  ?


                  "Membuat..."


                  :


                  "Cetak laporan",





                  onTap:


                  loadingPdf


                  ?


                  (){}


                  :


                  cetakPdf,



                ),






              ],



            )






          ],



        ),



      ),



    );


  }



}