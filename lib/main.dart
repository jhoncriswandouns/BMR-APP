// Import pustaka Flutter yang dibutuhkan untuk membuat tampilan UI
import 'package:flutter/material.dart';

// Import halaman input (halaman utama aplikasi)
import 'pages/input_page.dart';

// Fungsi utama yang pertama kali dijalankan saat aplikasi dimulai
void main() {
  // Menjalankan aplikasi Flutter dengan widget utama bernama BMRCalculator
  runApp(const BMRCalculator());
}

// Kelas utama aplikasi yang merupakan widget tanpa status (stateless widget)
class BMRCalculator extends StatelessWidget {
  const BMRCalculator({super.key});

  // Method build() digunakan untuk membangun struktur tampilan aplikasi
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Menghilangkan label "debug" di pojok kanan atas saat mode debug
      debugShowCheckedModeBanner: false,

      // Judul aplikasi (ditampilkan di task manager atau saat multi-tasking)
      title: 'BMR Calculator',

      // Tema aplikasi: menggunakan tema gelap (dark mode)
      theme: ThemeData.dark().copyWith(
        // Warna utama aplikasi
        primaryColor: const Color(0xFF0A0D22),

        // Warna latar belakang utama halaman
        scaffoldBackgroundColor: const Color(0xFF0A0D22),

        // Tema untuk AppBar agar warnanya senada
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF0A0D22),
        ),
      ),

      // Menentukan halaman pertama yang ditampilkan saat aplikasi dibuka
      home: const InputPage(),
    );
  }
}
