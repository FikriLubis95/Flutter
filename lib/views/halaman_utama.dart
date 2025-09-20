// import 'package:flutter/material.dart';
// import 'package:ppds_app/viewmodels/user_viewmodel.dart';
// import 'package:ppds_app/models/user_model.dart';

// class HalamanUtama extends StatefulWidget {
//   final String email; //=> email dari user yang login

//   HalamanUtama({required this.email});

//   @override
//   _HalamanUtamaState createState() => _HalamanUtamaState();
// }

// class _HalamanUtamaState extends State<HalamanUtama> {
//   final UserViewModel viewModel = UserViewModel();
//   User? user;

//   @override
//   void initState() {
//     super.initState();
//     //=> memanggil fungsi untuk mengambil data user dari database saat halaman dibuka
//     fetchUserData();
//   }

//   //=> fungsi ambil data user dari ViewModel
//   void fetchUserData() async {
//     User? u = await viewModel.getUser(widget.email);
//     setState(() {
//       user = u;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Halaman Utama')),
//       body: user == null
//           ? Center(
//               child: CircularProgressIndicator(),
//             ) //=> loading saat data belum siap
//           : SingleChildScrollView(
//               padding: EdgeInsets.all(16),
//               child: Card(
//                 //=> card data user di tengah dengan padding item 8 dp
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: Padding(
//                   padding: const EdgeInsets.all(8.0),
//                   child: Column(
//                     children: [
//                       _buildRow('Nama', user!.nama),
//                       _buildRow('NIK', user!.nik),
//                       _buildRow('Alamat', user!.alamat),
//                       _buildRow('No HP', user!.nohp),
//                       _buildRow('TTL', user!.ttl),
//                       _buildRow('Agama', user!.agama),
//                       _buildRow('Pendidikan', user!.pendidikan),
//                       _buildRow('Email', user!.email),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//     );
//   }

//   //=> helper function untuk membuat row label dan data
//   Widget _buildRow(String label, String value) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 8.0),
//       child: Row(
//         children: [
//           Expanded(
//             flex: 3,
//             child: Text(
//               label,
//               textAlign: TextAlign.right, //=> label rata kanan
//               style: TextStyle(fontWeight: FontWeight.bold),
//             ),
//           ),
//           SizedBox(width: 16),
//           Expanded(
//             flex: 5,
//             child: Text(
//               value,
//               textAlign: TextAlign.left, //=> data rata kiri
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import '../viewmodels/user_viewmodel.dart';
import '../models/user_model.dart';

class HalamanUtama extends StatefulWidget {
  final String email; //=> email dari user yang login

  HalamanUtama({required this.email});

  @override
  _HalamanUtamaState createState() => _HalamanUtamaState();
}

class _HalamanUtamaState extends State<HalamanUtama> {
  final UserViewModel viewModel = UserViewModel();
  User? user;

  @override
  void initState() {
    super.initState();
    //=> ambil data user saat halaman dibuka
    fetchUserData();
  }

  //=> ambil data user dari ViewModel
  void fetchUserData() async {
    User? u = await viewModel.getUser(widget.email); //=> cari data sesuai param
    setState(() {
      user = u;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Halaman Utama')),
      body: user == null
          ? Center(child: CircularProgressIndicator()) //=> loading
          : SingleChildScrollView(
              padding: EdgeInsets.all(16),

              // child: Column(
              //   children: [
              //     SizedBox(height: 16),
              //     ClipOval(
              //       child: Image.asset(
              //         'assets/images/cat.jpg', //=> ganti sesuai path asset kamu
              //         width: 120,
              //         height: 120,
              //         fit: BoxFit
              //             .cover, //=> biar fit tanpa ketarik atau kepotong aneh
              //       ),
              //     ),
              //     SizedBox(height: 24),
              //     //=> card dengan padding dan rounded
              //     Card(
              //       shape: RoundedRectangleBorder(
              //         borderRadius: BorderRadius.circular(12),
              //       ),
              //       child: Padding(
              //         padding: const EdgeInsets.symmetric(
              //           vertical: 8,
              //           horizontal: 16,
              //         ),
              //         child: Column(
              //           children: [
              //             _buildRow('Nama', user!.nama),
              //             _buildRow('NIK', user!.nik),
              //             _buildRow('Alamat', user!.alamat),
              //             _buildRow('No HP', user!.nohp),
              //             _buildRow('TTL', user!.ttl),
              //             _buildRow('Agama', user!.agama),
              //             _buildRow('Pendidikan', user!.pendidikan),
              //             _buildRow('Email', user!.email),
              //           ],
              //         ),
              //       ),
              //     ),
              //   ],
              // ),
              child: Column(
                children: [
                  SizedBox(height: 16),
                  ClipOval(
                    child: Image.asset(
                      'assets/images/cat.jpg',
                      width: 120,
                      height: 120,
                      fit: BoxFit.cover,
                    ),
                  ),
                  SizedBox(height: 24),
                  user == null
                      ? CircularProgressIndicator()
                      : Card(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              vertical: 8,
                              horizontal: 16,
                            ),
                            child: Column(
                              children: [
                                _buildRow('Nama', user!.nama),
                                _buildRow('NIK', user!.nik),
                                _buildRow('Alamat', user!.alamat),
                                _buildRow('No HP', user!.nohp),
                                _buildRow('TTL', user!.ttl),
                                _buildRow('Agama', user!.agama),
                                _buildRow('Pendidikan', user!.pendidikan),
                                _buildRow('Email', user!.email),
                              ],
                            ),
                          ),
                        ),
                ],
              ),
            ),
    );
  }

  //=> helper untuk row data
  Widget _buildRow(String label, String value) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              //=> label menempel ke kiri
              Text(label, style: TextStyle(fontWeight: FontWeight.bold)),
              //=> value menempel ke kanan
              Text(value, textAlign: TextAlign.right),
            ],
          ),
        ),
        Divider(color: Colors.blueGrey.shade200), //=> garis pemisah
      ],
    );
  }
}
