import 'package:flutter/material.dart';
import '../constants.dart'; // Mengimpor file yang berisi konstanta gaya teks, warna, dan ukuran

// Widget IconCard digunakan untuk menampilkan ikon dan label teks di bawahnya.
// Biasanya dipakai sebagai elemen dalam kartu (misalnya untuk pilihan jenis kelamin, aktivitas, dll).
class IconCard extends StatelessWidget {
  const IconCard({
    super.key,
    required this.icon,  // Jenis ikon yang akan ditampilkan
    required this.label, // Label teks di bawah ikon
  });

  // Properti yang akan diterima dari pemanggil widget
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      // Menyusun ikon dan teks secara vertikal di tengah
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        // Menampilkan ikon utama
        Icon(
          icon,
          size: 80.0, // Ukuran ikon besar agar mudah terlihat
        ),

        // Memberikan jarak vertikal antara ikon dan teks
        const SizedBox(
          height: 15.0,
        ),

        // Menampilkan label teks di bawah ikon
        Text(
          label,
          style: kLabelTextStyle, // Gaya teks diambil dari constants.dart
        ),
      ],
    );
  }
}
