import 'package:flutter/material.dart';
import 'package:ppds_app/viewmodels/user_viewmodel.dart';
import 'halaman_daftar.dart';
import 'halaman_utama.dart'; //=> part import class dan libs

class HalamanLogin extends StatefulWidget {
  @override
  _HalamanLoginState createState() => _HalamanLoginState();
}

class _HalamanLoginState extends State<HalamanLogin> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final UserViewModel viewModel = UserViewModel();

  //=> fungsi handle login
  void handleLogin() async {
    String email = emailController.text;
    String password = passwordController.text;

    String result = await viewModel.login(
      email,
      password,
    ); //=> calling viewmodel
    if (result == 'success') {
      //=> jika login berhasil tampilkan dialog
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: Text('Login Berhasil'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (_) => HalamanUtama(
                      email: email,
                    ), //=> param untuk validasi data di dalam app
                  ), //=> intent ke halaman utama
                );
              },
              child: Text('Masuk'),
            ),
          ],
        ),
      );
    } else {
      //=> jika login gagal tampilkan dialog error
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
        //=> card di tengah dengan padding 24 dp dan margin horizontal 18 dp
        child: Card(
          margin: EdgeInsets.symmetric(horizontal: 18),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: SingleChildScrollView(
              child: Column(
                //=> vertical item set
                children: [
                  Text('Email'),
                  SizedBox(height: 4),
                  //=> edit text email
                  TextField(
                    controller: emailController,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      contentPadding: EdgeInsets.symmetric(horizontal: 8),
                    ),
                  ),
                  SizedBox(height: 16),
                  Text('Password'),
                  SizedBox(height: 4),
                  //=> edit text password
                  TextField(
                    controller: passwordController,
                    obscureText: true,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      contentPadding: EdgeInsets.symmetric(horizontal: 8),
                    ),
                  ),
                  SizedBox(height: 24),
                  //=> tombol login dengan gradasi
                  Container(
                    width: double.infinity,
                    height: 50,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      gradient: LinearGradient(
                        colors: [Colors.blue, Colors.teal],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                    child: TextButton(
                      onPressed: handleLogin, //=> call funct
                      child: Text(
                        'Masuk',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                  SizedBox(height: 16),
                  //=> text daftar
                  Row(
                    //=> horizontal item set
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Belum punya akun? '),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => HalamanDaftar()),
                          );
                        },
                        child: Text(
                          'Daftar',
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
}
