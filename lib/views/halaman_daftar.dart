import 'package:flutter/material.dart';
import 'package:ppds_app/models/user_model.dart';
import 'package:ppds_app/viewmodels/user_viewmodel.dart';
import 'halaman_login.dart';

class HalamanDaftar extends StatefulWidget {
  @override
  _HalamanDaftarState createState() => _HalamanDaftarState();
}

class _HalamanDaftarState extends State<HalamanDaftar> {
  //=> controller untuk tiap field form
  final TextEditingController namaController = TextEditingController();
  final TextEditingController nikController = TextEditingController();
  final TextEditingController alamatController = TextEditingController();
  final TextEditingController nohpController = TextEditingController();
  final TextEditingController ttlController = TextEditingController();
  final TextEditingController agamaController = TextEditingController();
  final TextEditingController pendidikanController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  final UserViewModel viewModel = UserViewModel();

  //=> fungsi handle daftar user
  void handleRegister() async {
    //=> membuat object User dari data form
    User user = User(
      nama: namaController.text,
      nik: nikController.text,
      alamat: alamatController.text,
      nohp: nohpController.text,
      ttl: ttlController.text,
      agama: agamaController.text,
      pendidikan: pendidikanController.text,
      email: emailController.text,
      password: passwordController.text,
    );

    //=> panggil ViewModel untuk insert ke database
    String result = await viewModel.register(user);

    if (result == 'success') {
      //=> jika berhasil tampilkan dialog sukses
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: Text('Berhasil'),
          content: Text('Data berhasil didaftarkan, silahkan login'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => HalamanLogin()),
                );
              },
              child: Text('Login'),
            ),
          ],
        ),
      );
    } else {
      //=> jika gagal tampilkan dialog error
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: Text('Error'),
          content: Text(result),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('OK'),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        //=> card dengan padding dan rounded
        child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          margin: EdgeInsets.symmetric(horizontal: 18, vertical: 24),
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: SingleChildScrollView(
              //=> scroll agar bisa diakses di layar kecil
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  //=> buat tiap field dengan label dan edit text
                  _buildTextField('Nama', namaController),
                  _buildTextField('NIK', nikController),
                  _buildTextField('Alamat', alamatController),
                  _buildTextField('No HP', nohpController),
                  _buildTextField('TTL', ttlController),
                  _buildTextField('Agama', agamaController),
                  _buildTextField('Pendidikan', pendidikanController),
                  _buildTextField('Email', emailController),
                  _buildTextField(
                    'Password',
                    passwordController,
                    obscureText: true,
                  ),
                  SizedBox(height: 24),
                  //=> tombol daftar berwarna hijau
                  Container(
                    width: double.infinity,
                    height: 50,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: Colors.green,
                    ),
                    child: TextButton(
                      onPressed: handleRegister,
                      child: Text(
                        'Daftar',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                  SizedBox(height: 16),
                  //=> text login jika sudah punya akun
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Sudah punya akun? '),
                      GestureDetector(
                        onTap: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (_) => HalamanLogin()),
                          );
                        },
                        child: Text(
                          'Login',
                          style: TextStyle(
                            color: Colors.blue,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  //=> helper function untuk membuat textfield dengan label
  Widget _buildTextField(
    String label,
    TextEditingController controller, {
    bool obscureText = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label),
          SizedBox(height: 4),
          TextField(
            controller: controller,
            obscureText: obscureText,
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: Colors.blue),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
