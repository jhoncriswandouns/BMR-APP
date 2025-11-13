import 'package:flutter/material.dart';

// Widget RoundIconButton digunakan untuk membuat tombol berbentuk lingkaran
// yang berisi ikon di dalamnya. Biasanya dipakai untuk kontrol kecil seperti
// tombol tambah/kurang di aplikasi kalkulator BMR atau BMI.
class RoundIconButton extends StatelessWidget {
  const RoundIconButton({
    super.key,
    required this.icon, // Ikon yang akan ditampilkan di tengah tombol
    required this.onPressed, // Fungsi yang dijalankan saat tombol ditekan
  });

  // Parameter wajib: ikon dan aksi ketika tombol ditekan
  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return RawMaterialButton(
      elevation: 0.0, // Menghilangkan efek bayangan default tombol
      onPressed: onPressed, // Fungsi callback ketika tombol ditekan

      // Menentukan ukuran tombol agar tetap proporsional (lingkaran kecil)
      constraints: const BoxConstraints.tightFor(
        width: 56.0, // Lebar tombol
        height: 56.0, // Tinggi tombol
      ),

      // Membuat bentuk tombol menjadi lingkaran
      shape: const CircleBorder(),

      // Warna latar belakang tombol
      fillColor: const Color(0xFF4C4F5E),

      // Isi tombol berupa ikon yang ditentukan dari parameter
      child: Icon(icon),
    );
  }
}
