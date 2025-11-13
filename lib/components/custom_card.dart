import 'package:flutter/material.dart';

// Widget CustomCard adalah komponen kartu serbaguna yang bisa digunakan
// untuk menampilkan konten dengan warna dan aksi tertentu (seperti tombol).
class CustomCard extends StatelessWidget {
  const CustomCard({
    super.key,
    required this.color,     // Warna latar belakang kartu
    required this.cardChild, // Widget isi di dalam kartu
    this.onPress,            // Fungsi opsional yang dijalankan saat kartu ditekan
  });

  final Color color;
  final Widget cardChild;
  final VoidCallback? onPress; // VoidCallback? artinya boleh null (tidak harus punya aksi)

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      // GestureDetector membuat seluruh kartu bisa mendeteksi interaksi sentuhan (tap)
      onTap: onPress, // Menjalankan fungsi jika onPress tidak null

      // Container sebagai wadah utama tampilan kartu
      child: Container(
        margin: const EdgeInsets.all(15.0), // Memberikan jarak luar di sekeliling kartu
        decoration: BoxDecoration(
          color: color, // Warna latar belakang kartu
          borderRadius: BorderRadius.circular(10.0), // Membuat sudut kartu membulat
        ),

        // Menampilkan widget anak (konten utama kartu)
        child: cardChild,
      ),
    );
  }
}
