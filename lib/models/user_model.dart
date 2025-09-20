//=> model untuk user yang menyimpan data user
class User {
  int? id;
  String nama;
  String nik;
  String alamat;
  String nohp;
  String ttl;
  String agama;
  String pendidikan;
  String email;
  String password;

  //=> konstruktor untuk membuat object user
  User({
    this.id,
    required this.nama,
    required this.nik,
    required this.alamat,
    required this.nohp,
    required this.ttl,
    required this.agama,
    required this.pendidikan,
    required this.email,
    required this.password,
  });

  //=> konversi object User menjadi Map untuk disimpan ke SQLite
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nama': nama,
      'nik': nik,
      'alamat': alamat,
      'nohp': nohp,
      'ttl': ttl,
      'agama': agama,
      'pendidikan': pendidikan,
      'email': email,
      'password': password,
    };
  }

  //=> membuat object User dari Map hasil query SQLite
  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: map['id'],
      nama: map['nama'],
      nik: map['nik'],
      alamat: map['alamat'],
      nohp: map['nohp'],
      ttl: map['ttl'],
      agama: map['agama'],
      pendidikan: map['pendidikan'],
      email: map['email'],
      password: map['password'],
    );
  }
}
