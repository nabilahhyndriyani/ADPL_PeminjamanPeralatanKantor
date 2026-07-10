class UserModel {

  final int id;
  final String nip;
 final String nama;
  final String role;

  UserModel({
    required this.id,
    required this.nip,
    required this.nama,
    required this.role,

  });
  factory UserModel.fromJson(
    Map<String, dynamic> json
  ) {
    return UserModel(
      id: json["id"] ?? 0,
      nip: json["nip"] ?? "",
      nama: json["nama"] ?? "",
      role: json["role"] ?? "",
    );
  }
  Map<String, dynamic> toJson() {

    return {
      "id": id,
      "nip": nip,
      "nama": nama,
      "role": role,
    };
  }
}