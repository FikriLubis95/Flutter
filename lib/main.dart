import 'package:flutter/material.dart';
import 'package:ppds_app/views/halaman_login.dart';

//=> static data base code mvvm
//=>

class MyApp extends StatelessWidget {
  const MyApp({super.key}); //=> stateless untuk static class

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      //=> widget
      title: 'PPDS App', //=> item
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'MyCustomFont',
        primarySwatch: Colors.blue, // untuk warna aplikasi
      ),
      home: HalamanLogin(), //=>ke halaman login
    );
  }
}

void main() {
  runApp(const MyApp()); //=> panggil pakai const
}
