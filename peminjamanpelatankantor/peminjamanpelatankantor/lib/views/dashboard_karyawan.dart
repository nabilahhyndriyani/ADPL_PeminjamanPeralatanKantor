import 'package:flutter/material.dart';

import 'login_screen.dart';
import 'katalog_screen.dart';
import 'riwayat_screen.dart';
import 'profile_screen.dart';

import '../screen/informasi_peralatan_screen.dart';
import '../screen/dipinjam_screen.dart';



class DashboardKaryawan extends StatefulWidget {


  final int id;

  final String nama;

  final String nip;

  final String email;



  const DashboardKaryawan({

    super.key,

    required this.id,

    required this.nama,

    required this.nip,

    required this.email,

  });



  @override
  State<DashboardKaryawan> createState() =>
      _DashboardKaryawanState();

}





class _DashboardKaryawanState
    extends State<DashboardKaryawan> {



  int index = 0;



  late final List<Widget> pages;





  @override
void initState(){

  super.initState();


  pages = [

    HomeDashboard(

      nama: widget.nama,

      onMenuTap: (value){

        setState((){

          index = value;

        });

      },

    ),


    KatalogScreen(

      userId: widget.id,

    ),



    const InformasiPeralatanScreen(),



    DipinjamScreen(

      userId: widget.id,

    ),



    RiwayatScreen(

      userId: widget.id,

    ),



    ProfileScreen(

      nama: widget.nama,

      nip: widget.nip,

      email: widget.email,

    ),


  ];


}

  @override
  Widget build(BuildContext context){



    return Scaffold(



      body: IndexedStack(


        index:index,


        children:pages,


      ),





      bottomNavigationBar:
      BottomNavigationBar(



        currentIndex:index,


        type:
        BottomNavigationBarType.fixed,



        selectedItemColor:
        const Color(0xff2563EB),



        unselectedItemColor:
        Colors.grey,



        onTap:(value){



          setState((){


            index=value;


          });



        },





        items:const [



          BottomNavigationBarItem(

            icon:
            Icon(Icons.home),

            label:
            "Home",

          ),




          BottomNavigationBarItem(

            icon:
            Icon(Icons.inventory_2),

            label:
            "Katalog",

          ),




          BottomNavigationBarItem(

            icon:
            Icon(Icons.info),

            label:
            "Informasi",

          ),




          BottomNavigationBarItem(

            icon:
            Icon(Icons.assignment),

            label:
            "Dipinjam",

          ),




          BottomNavigationBarItem(

            icon:
            Icon(Icons.history),

            label:
            "Riwayat",

          ),




          BottomNavigationBarItem(

            icon:
            Icon(Icons.person),

            label:
            "Profil",

          ),



        ],



      ),



    );


  }



}
class HomeDashboard extends StatelessWidget {


  final String nama;


  final Function(int) onMenuTap;




  const HomeDashboard({


    super.key,


    required this.nama,


    required this.onMenuTap,


  });






  @override
  Widget build(BuildContext context){



    return Scaffold(



      backgroundColor:
      const Color(0xffF8FAFC),





      appBar: AppBar(



        backgroundColor:
        const Color(0xff2563EB),



        centerTitle:true,



        automaticallyImplyLeading:false,



        title:
        const Text(


          "Dashboard Karyawan",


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


              Icons.logout,


              color:
              Colors.white,


            ),




            onPressed:(){



              Navigator.pushReplacement(


                context,


                MaterialPageRoute(


                  builder:(_)=>
                  const LoginScreen(),


                ),


              );


            },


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




            Container(



              width:
              double.infinity,



              padding:
              const EdgeInsets.all(20),




              decoration:
              BoxDecoration(



                color:
                const Color(0xff2563EB),




                borderRadius:
                BorderRadius.circular(20),



              ),




              child:
              Column(



                crossAxisAlignment:
                CrossAxisAlignment.start,



                children:[



                  const Text(



                    "Selamat Datang 👋",



                    style:
                    TextStyle(



                      color:
                      Colors.white,



                      fontSize:
                      18,


                    ),



                  ),





                  const SizedBox(
                    height:10,
                  ),





                  Text(



                    nama,



                    style:
                    const TextStyle(



                      color:
                      Colors.white,



                      fontSize:
                      25,



                      fontWeight:
                      FontWeight.bold,



                    ),



                  ),





                  const SizedBox(
                    height:10,
                  ),




                  const Text(



                    "Silakan pilih menu untuk melakukan peminjaman peralatan kantor.",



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
              height:25,
            ),






            const Text(



              "Menu Utama",



              style:
              TextStyle(



                fontSize:
                22,



                fontWeight:
                FontWeight.bold,



              ),



            ),







            const SizedBox(
              height:15,
            ),






            _menuCard(

              icon:
              Icons.inventory_2,

              title:
              "Katalog Peminjaman",

              subtitle:
              "Lihat daftar peralatan yang tersedia",

              onTap:(){

                onMenuTap(1);

              },


            ),






            _menuCard(

              icon:
              Icons.info,

              title:
              "Informasi Peralatan",

              subtitle:
              "Lihat informasi seluruh peralatan",

              onTap:(){

                onMenuTap(2);

              },


            ),





            _menuCard(

              icon:
              Icons.assignment,

              title:
              "Barang Dipinjam",

              subtitle:
              "Lihat barang yang sedang dipinjam",

              onTap:(){

                onMenuTap(3);

              },


            ),






            _menuCard(

              icon:
              Icons.history,

              title:
              "Riwayat Peminjaman",

              subtitle:
              "Lihat riwayat peminjaman",

              onTap:(){

                onMenuTap(4);

              },


            ),





            _menuCard(

              icon:
              Icons.person,

              title:
              "Profil Saya",

              subtitle:
              "Lihat informasi akun",

              onTap:(){

                onMenuTap(5);

              },


            ),




          ],



        ),



      ),



    );

  }







  Widget _menuCard({



    required IconData icon,


    required String title,


    required String subtitle,


    required VoidCallback onTap,


  }){



    return Card(



      elevation:3,



      margin:
      const EdgeInsets.only(
        bottom:12,
      ),




      child:
      ListTile(



        leading:
        Icon(

          icon,

          color:
          const Color(0xff2563EB),

        ),





        title:
        Text(


          title,


          style:
          const TextStyle(



            fontWeight:
            FontWeight.bold,



          ),


        ),





        subtitle:
        Text(
          subtitle,
        ),





        trailing:
        const Icon(

          Icons.arrow_forward_ios,

          size:
          18,

        ),




        onTap:
        onTap,



      ),



    );


  }




}