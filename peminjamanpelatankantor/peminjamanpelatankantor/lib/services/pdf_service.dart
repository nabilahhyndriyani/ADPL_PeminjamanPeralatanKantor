import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';



class PdfService {



  static Future<void> generateLaporan(
      List data
      ) async {



    final pdf = pw.Document();




    pdf.addPage(


      pw.MultiPage(


        build: (context) => [



          // JUDUL LAPORAN TENGAH
          pw.Center(


            child: pw.Text(


              "LAPORAN PEMINJAMAN ALAT",


              style: pw.TextStyle(


                fontSize: 20,


                fontWeight: pw.FontWeight.bold,


              ),


            ),


          ),




          pw.SizedBox(


            height: 25,


          ),





          pw.Table.fromTextArray(



            headers: [


              "Nama",

              "NIP",

              "Alat",

              "Kategori",

              "Jumlah",

              "Tanggal",

              "Status",


            ],





            data: data.map((item) {



              return [



                item["nama"] ?? "-",


                item["nip"] ?? "-",


                item["nama_alat"] ?? "-",


                item["kategori"] ?? "-",


                item["jumlah_pinjam"]?.toString() ?? "-",


                item["tanggal_pinjam"] ?? "-",


                item["status"] ?? "-",



              ];



            }).toList(),




            // Biar tabel lebih rapi
            border: pw.TableBorder.all(),


            headerStyle: pw.TextStyle(


              fontWeight: pw.FontWeight.bold,


            ),



            cellAlignment:
            pw.Alignment.center,



          ),




        ],



      ),



    );






    await Printing.layoutPdf(


      onLayout: (format) async {


        return pdf.save();


      },


    );



  }



}