class AlatModel {
  final int id;
  final String namaAlat;
  final String kategori;
  final int stok;

  AlatModel({
    required this.id,
    required this.namaAlat,
    required this.kategori,
    required this.stok,
  });

  factory AlatModel.fromJson(Map<String, dynamic> json) {
    return AlatModel(
      id: json["id"],
      namaAlat: json["nama_alat"],
      kategori: json["kategori"],
      stok: json["stok"],
    );
  }
}