import 'package:flutter/material.dart';
import '../constants.dart'; // Mengimpor file constants.dart yang berisi nilai warna, ukuran, dan gaya teks

// Widget stateless untuk membuat tombol besar di bagian bawah layar
class BottomButton extends StatelessWidget {
  const BottomButton({
    super.key,
    required this.onTap, // Fungsi yang akan dijalankan ketika tombol ditekan
    required this.buttonTitle, // Teks yang ditampilkan di dalam tombol
  });

  // Callback fungsi ketika tombol ditekan
  final VoidCallback onTap;

  // Judul atau teks tombol
  final String buttonTitle;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      // GestureDetector digunakan agar Container dapat merespons sentuhan pengguna
      onTap: onTap, // Menjalankan fungsi onTap ketika tombol ditekan
      child: Container(
        color: kBottomContainerColor, // Warna tombol diambil dari constants.dart
        margin: const EdgeInsets.only(top: 10.0), // Jarak tombol dari elemen di atasnya
        padding: const EdgeInsets.only(bottom: 20.0), // Jarak isi tombol dari bawah
        width: double.infinity, // Tombol mengisi lebar layar penuh
        height: kBottomContainerHeight, // Tinggi tombol (nilai dari constants.dart)
        child: Center(
          // Menempatkan teks di tengah tombol
          child: Text(
            buttonTitle, // Menampilkan teks sesuai dengan parameter
            style: kLargeButtonTextStyle, // Gaya teks besar dari constants.dart
          ),
        ),
      ),
    );
  }
}
