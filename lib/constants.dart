// Import pustaka Flutter untuk mendukung elemen tampilan UI
import 'package:flutter/material.dart';

// =========================================
// KONSTANTA DESAIN DAN NILAI DEFAULT
// =========================================

// Tinggi container bagian bawah (biasanya tombol "Hitung" atau sejenisnya)
const kBottomContainerHeight = 80.0;

// Warna kartu (card) ketika dipilih / aktif
const kActiveCardColor = Color(0xFF1D1E33);

// Warna kartu (card) ketika tidak dipilih / tidak aktif
const kInactiveCardColor = Color(0xFF111328);

// Warna untuk container bagian bawah (biasanya tombol utama)
const kBottomContainerColor = Color(0xFFEB1555);

// =========================================
// ENUM UNTUK MENENTUKAN JENIS KELAMIN
// =========================================

// Enum digunakan untuk membedakan jenis kelamin dalam input data
// Misalnya: user memilih "male" atau "female"
enum Gender { male, female }

// =========================================
// GAYA TEKS (TEXT STYLE) UNTUK KOMPONEN UI
// =========================================

// Gaya teks untuk label kecil (contoh: "HEIGHT", "WEIGHT")
const kLabelTextStyle = TextStyle(
  fontSize: 18.0,
  color: Color(0xFF8D8E98),
);

// Gaya teks untuk angka utama (contoh: nilai tinggi badan atau berat badan)
const kNumberTextStyle = TextStyle(
  fontSize: 50.0,
  fontWeight: FontWeight.w900,
);

// Gaya teks untuk tombol besar (contoh: tombol "HITUNG BMR")
const kLargeButtonTextStyle = TextStyle(
  fontSize: 25.0,
  fontWeight: FontWeight.bold,
);

// Gaya teks untuk judul halaman hasil (contoh: "HASIL PERHITUNGAN")
const kTitleTextStyle = TextStyle(
  fontSize: 50.0,
  fontWeight: FontWeight.bold,
);

// Gaya teks untuk label hasil (contoh: "NORMAL", "TINGGI", dsb.)
const kResultTextStyle = TextStyle(
  color: Color(0xFF24D876), // Hijau terang menandakan hasil positif
  fontSize: 22.0,
  fontWeight: FontWeight.bold,
);

// Gaya teks untuk angka hasil BMR yang besar di halaman hasil
const kBMRTextStyle = TextStyle(
  fontSize: 100.0,
  fontWeight: FontWeight.bold,
);

// Gaya teks untuk deskripsi hasil (penjelasan tambahan di bawah angka BMR)
const kBodyTextStyle = TextStyle(
  fontSize: 22.0,
);
