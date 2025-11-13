// Import library matematika untuk operasi perhitungan
import 'dart:math';

// Import file konstanta yang berisi enum Gender dan style UI
import 'constants.dart';

// =========================================
// KELAS UTAMA: CALCULATOR
// =========================================
// Kelas ini bertugas melakukan perhitungan BMR dan memberikan interpretasinya
class Calculator {
  // Konstruktor dengan parameter wajib (height, weight, age, gender)
  Calculator({
    required this.height,
    required this.weight,
    required this.age,
    required this.gender,
  });

  // Deklarasi variabel input dari pengguna
  final int height; // tinggi badan (cm)
  final int weight; // berat badan (kg)
  final int age;    // umur (tahun)
  final Gender gender; // jenis kelamin (male/female)

  // Variabel privat untuk menyimpan hasil BMR setelah dihitung
  double _bmr = 0.0;

  // =========================================
  // Fungsi untuk menghitung nilai BMR (Basal Metabolic Rate)
  // =========================================
  String calculateBMR() {
    // Menggunakan rumus Mifflin-St Jeor Equation:
    // Pria: (10 × berat) + (6.25 × tinggi) - (5 × usia) + 5
    // Wanita: (10 × berat) + (6.25 × tinggi) - (5 × usia) - 161
    if (gender == Gender.male) {
      _bmr = (10 * weight) + (6.25 * height) - (5 * age) + 5;
    } else {
      _bmr = (10 * weight) + (6.25 * height) - (5 * age) - 161;
    }

    // Mengembalikan hasil dalam format string dengan 1 angka di belakang koma
    return _bmr.toStringAsFixed(1);
  }

  // =========================================
  // Fungsi untuk mengkategorikan hasil BMR
  // =========================================
  String getResult() {
    if (_bmr >= 2000) {
      return 'TINGGI';
    } else if (_bmr >= 1500) {
      return 'NORMAL';
    } else {
      return 'RENDAH';
    }
  }

  // =========================================
  // Fungsi untuk memberikan interpretasi dari hasil BMR
  // =========================================
  String getInterpretation() {
    if (_bmr >= 2000) {
      return 'BMR Anda tinggi. Tubuh Anda membakar kalori lebih banyak saat istirahat.';
    } else if (_bmr >= 1500) {
      return 'BMR Anda normal. Pertahankan pola hidup sehat Anda!';
    } else {
      return 'BMR Anda rendah. Konsultasikan dengan ahli gizi untuk pola makan yang tepat.';
    }
  }

  // =========================================
  // Fungsi untuk menghitung kebutuhan kalori harian
  // Berdasarkan tingkat aktivitas fisik
  // =========================================
  Map<String, String> getCalorieNeeds() {
    // Rumus menggunakan faktor aktivitas:
    // Sedentary = BMR × 1.2
    // Lightly active = BMR × 1.375
    // Moderately active = BMR × 1.55
    // Very active = BMR × 1.725
    // Extra active = BMR × 1.9
    return {
      'Sedentary (tidak aktif)': (_bmr * 1.2).toStringAsFixed(0),
      'Lightly active (olahraga 1-3x/minggu)': (_bmr * 1.375).toStringAsFixed(0),
      'Moderately active (olahraga 3-5x/minggu)': (_bmr * 1.55).toStringAsFixed(0),
      'Very active (olahraga 6-7x/minggu)': (_bmr * 1.725).toStringAsFixed(0),
      'Extra active (olahraga 2x/hari)': (_bmr * 1.9).toStringAsFixed(0),
    };
  }
}
