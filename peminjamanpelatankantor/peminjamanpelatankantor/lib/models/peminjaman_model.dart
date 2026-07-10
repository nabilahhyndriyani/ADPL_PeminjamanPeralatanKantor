class PeminjamanModel {


  final int id;

  final int userId;

  final int alatId;

  final int jumlahPinjam;

  final String tanggalPinjam;

  final String tanggalKembali;

  final String status;


  final String nama;

  final String nip;

  final String namaAlat;

  final String kategori;




  PeminjamanModel({

    required this.id,

    required this.userId,

    required this.alatId,

    required this.jumlahPinjam,

    required this.tanggalPinjam,

    required this.tanggalKembali,

    required this.status,

    required this.nama,

    required this.nip,

    required this.namaAlat,

    required this.kategori,

  });








  factory PeminjamanModel.fromJson(
      Map<String,dynamic> json
      ){


    return PeminjamanModel(

      id:
      json["id"] ?? 0,


      userId:
      json["user_id"] ?? 0,


      alatId:
      json["alat_id"] ?? 0,


      jumlahPinjam:
      json["jumlah_pinjam"] ?? 0,


      tanggalPinjam:
      json["tanggal_pinjam"] ?? "",


      tanggalKembali:
      json["tanggal_kembali"] ?? "-",


      status:
      json["status"] ?? "",


      nama:
      json["nama"] ?? "",


      nip:
      json["nip"] ?? "",


      namaAlat:
      json["nama_alat"] ?? "",


      kategori:
      json["kategori"] ?? "",


    );


  }


}