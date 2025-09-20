import 'package:ppds_app/helper/database_helper.dart';
import 'package:ppds_app/models/user_model.dart';

//=> class ViewModel untuk menghandle logic login dan register
class UserViewModel {
  final DatabaseHelper _dbHelper = DatabaseHelper();

  //=> login: cek email dan password sesuai database
  Future<String> login(String email, String password) async {
    if (email.isEmpty || password.isEmpty) {
      return 'Email atau Password tidak boleh kosong';
    }
    User? user = await _dbHelper.getUserByEmail(email);
    if (user == null) return 'Email tidak terdaftar';
    if (user.password != password) return 'Password salah';
    return 'success';
  }

  //=> daftar: menambahkan user ke database
  Future<String> register(User user) async {
    try {
      await _dbHelper.insertUser(user);
      return 'success';
    } catch (e) {
      return 'Email sudah terdaftar';
    }
  }

  //=> mengambil semua data user
  Future<User?> getUser(String email) async {
    return await _dbHelper.getUserByEmail(email);
  }
}
