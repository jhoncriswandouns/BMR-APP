import 'package:flutter/material.dart';
import '../constants.dart'; // File berisi konstanta gaya teks dan warna
import '../components/bottom_button.dart'; // Komponen tombol bagian bawah
import '../components/custom_card.dart'; // Komponen kartu tampilan hasil

// Widget ResultPage menampilkan hasil perhitungan BMR dan kebutuhan kalori
class ResultPage extends StatelessWidget {
  const ResultPage({
    super.key,
    required this.bmrResult, // Nilai hasil perhitungan BMR
    required this.resultText, // Kategori hasil (misalnya: Normal, Rendah, Tinggi)
    required this.interpretation, // Penjelasan hasil
    required this.calorieNeeds, // Map berisi kebutuhan kalori harian berdasarkan tingkat aktivitas
  });

  // Deklarasi variabel final karena nilainya tidak akan berubah
  final String bmrResult;
  final String resultText;
  final String interpretation;
  final Map<String, String> calorieNeeds;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Scaffold membangun struktur utama halaman (AppBar + Body)
      appBar: AppBar(
        title: const Text('HASIL BMR'),
        centerTitle: true, // Judul ditengah
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly, // Bagi ruang secara merata vertikal
        crossAxisAlignment: CrossAxisAlignment.stretch, // Lebar widget mengikuti layar
        children: <Widget>[
          // Bagian atas menampilkan judul kecil "Hasil Anda"
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(15.0),
              alignment: Alignment.bottomLeft,
              child: const Text(
                'Hasil Anda',
                style: kTitleTextStyle, // Gaya teks dari constants.dart
              ),
            ),
          ),

          // Bagian utama berisi hasil perhitungan dan interpretasi
          Expanded(
            flex: 5, // Mengambil 5 bagian dari total ruang yang tersedia
            child: CustomCard(
              color: kActiveCardColor, // Warna kartu dari constants.dart
              cardChild: SingleChildScrollView(
                // Scroll view agar bisa digulir jika isi melebihi layar
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: <Widget>[
                    const SizedBox(height: 20.0),

                    // Menampilkan kategori hasil (misal: NORMAL)
                    Text(
                      resultText.toUpperCase(),
                      style: kResultTextStyle,
                    ),

                    // Menampilkan nilai BMR yang dihitung
                    Text(
                      bmrResult,
                      style: kBMRTextStyle,
                    ),

                    // Label tambahan
                    const Text(
                      'kalori/hari',
                      style: kLabelTextStyle,
                    ),

                    const SizedBox(height: 20.0),

                    // Menampilkan penjelasan interpretasi hasil BMR
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      child: Text(
                        interpretation,
                        textAlign: TextAlign.center,
                        style: kBodyTextStyle,
                      ),
                    ),

                    const SizedBox(height: 30.0),

                    // Judul bagian kebutuhan kalori harian
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.0),
                      child: Text(
                        'Kebutuhan Kalori Harian Berdasarkan Aktivitas:',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 18.0,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFFEB1555),
                        ),
                      ),
                    ),

                    const SizedBox(height: 15.0),

                    // Menampilkan daftar kebutuhan kalori berdasarkan aktivitas
                    // Menggunakan map untuk membuat satu baris untuk setiap pasangan key-value
                    ...calorieNeeds.entries.map((entry) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20.0,
                          vertical: 5.0,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            // Nama aktivitas (key dari map)
                            Expanded(
                              child: Text(
                                entry.key,
                                style: const TextStyle(fontSize: 14.0),
                              ),
                            ),
                            // Jumlah kalori (value dari map)
                            Text(
                              '${entry.value} kal',
                              style: const TextStyle(
                                fontSize: 16.0,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF24D876),
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),

                    const SizedBox(height: 20.0),
                  ],
                ),
              ),
            ),
          ),

          // Tombol untuk kembali ke halaman sebelumnya (mengulang perhitungan)
          BottomButton(
            buttonTitle: 'HITUNG ULANG',
            onTap: () {
              Navigator.pop(context); // Kembali ke halaman sebelumnya
            },
          ),
        ],
      ),
    );
  }
}
