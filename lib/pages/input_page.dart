// Import pustaka Flutter dan ikon dari FontAwesome
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

// Import komponen dan file pendukung
import '../components/icon_card.dart';
import '../components/custom_card.dart';
import '../constants.dart';
import '../components/bottom_button.dart';
import '../components/round_icon_button.dart';
import 'result_page.dart';
import '../calculator.dart';

// =========================================
// HALAMAN INPUT UTAMA BMR CALCULATOR
// =========================================
class InputPage extends StatefulWidget {
  const InputPage({super.key});

  @override
  State<InputPage> createState() => _InputPageState();
}

// =========================================
// STATE UNTUK MENYIMPAN NILAI INPUT PENGGUNA
// =========================================
class _InputPageState extends State<InputPage> {
  // Variabel untuk menyimpan jenis kelamin yang dipilih
  Gender? selectedGender;

  // Nilai awal tinggi (cm), berat (kg), dan umur (tahun)
  int height = 170;
  int weight = 60;
  int age = 25;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // =========================================
      // BAGIAN APPBAR (JUDUL APLIKASI)
      // =========================================
      appBar: AppBar(
        title: const Text('BMR CALCULATOR'),
        centerTitle: true,
      ),

      // =========================================
      // BAGIAN ISI HALAMAN (BODY)
      // =========================================
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          // =========================================
          // BAGIAN PILIHAN GENDER (PRIA / WANITA)
          // =========================================
          Expanded(
            child: Row(
              children: <Widget>[
                // Pilihan untuk PRIA
                Expanded(
                  child: CustomCard(
                    onPress: () {
                      setState(() {
                        selectedGender = Gender.male;
                      });
                    },
                    color: selectedGender == Gender.male
                        ? kActiveCardColor
                        : kInactiveCardColor,
                    cardChild: const IconCard(
                      icon: FontAwesomeIcons.mars,
                      label: 'PRIA',
                    ),
                  ),
                ),
                // Pilihan untuk WANITA
                Expanded(
                  child: CustomCard(
                    onPress: () {
                      setState(() {
                        selectedGender = Gender.female;
                      });
                    },
                    color: selectedGender == Gender.female
                        ? kActiveCardColor
                        : kInactiveCardColor,
                    cardChild: const IconCard(
                      icon: FontAwesomeIcons.venus,
                      label: 'WANITA',
                    ),
                  ),
                ),
              ],
            ),
          ),

          // =========================================
          // BAGIAN INPUT TINGGI BADAN DENGAN SLIDER
          // =========================================
          Expanded(
            child: CustomCard(
              color: kActiveCardColor,
              cardChild: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  const Text('TINGGI', style: kLabelTextStyle),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: <Widget>[
                      // Menampilkan nilai tinggi yang dipilih
                      Text(height.toString(), style: kNumberTextStyle),
                      const Text(' cm', style: kLabelTextStyle),
                    ],
                  ),
                  // Slider untuk mengubah nilai tinggi badan
                  SliderTheme(
                    data: SliderTheme.of(context).copyWith(
                      inactiveTrackColor: const Color(0xFF8D8E98),
                      activeTrackColor: Colors.white,
                      thumbColor: const Color(0xFFEB1555),
                      overlayColor: const Color(0x29EB1555),
                      thumbShape:
                          const RoundSliderThumbShape(enabledThumbRadius: 15.0),
                      overlayShape:
                          const RoundSliderOverlayShape(overlayRadius: 30.0),
                    ),
                    child: Slider(
                      value: height.toDouble(),
                      min: 120.0,
                      max: 220.0,
                      onChanged: (double newValue) {
                        setState(() {
                          height = newValue.round(); // ubah nilai tinggi
                        });
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),

          // =========================================
          // BAGIAN INPUT BERAT DAN UMUR
          // =========================================
          Expanded(
            child: Row(
              children: <Widget>[
                // ======= BERAT =======
                Expanded(
                  child: CustomCard(
                    color: kActiveCardColor,
                    cardChild: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        const Text('BERAT', style: kLabelTextStyle),
                        Text(weight.toString(), style: kNumberTextStyle),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: <Widget>[
                            // Tombol "-" untuk menurunkan berat
                            RoundIconButton(
                              icon: FontAwesomeIcons.minus,
                              onPressed: () {
                                setState(() {
                                  weight--;
                                });
                              },
                            ),
                            const SizedBox(width: 10.0),
                            // Tombol "+" untuk menaikkan berat
                            RoundIconButton(
                              icon: FontAwesomeIcons.plus,
                              onPressed: () {
                                setState(() {
                                  weight++;
                                });
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                // ======= UMUR =======
                Expanded(
                  child: CustomCard(
                    color: kActiveCardColor,
                    cardChild: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        const Text('UMUR', style: kLabelTextStyle),
                        Text(age.toString(), style: kNumberTextStyle),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: <Widget>[
                            // Tombol "-" untuk menurunkan umur
                            RoundIconButton(
                              icon: FontAwesomeIcons.minus,
                              onPressed: () {
                                setState(() {
                                  age--;
                                });
                              },
                            ),
                            const SizedBox(width: 10.0),
                            // Tombol "+" untuk menaikkan umur
                            RoundIconButton(
                              icon: FontAwesomeIcons.plus,
                              onPressed: () {
                                setState(() {
                                  age++;
                                });
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          // =========================================
          // TOMBOL BAWAH UNTUK MENGHITUNG BMR
          // =========================================
          BottomButton(
            buttonTitle: 'HITUNG',
            onTap: () {
              // Membuat objek Calculator dengan data input pengguna
              Calculator calc = Calculator(
                height: height,
                weight: weight,
                age: age,
                gender: selectedGender ?? Gender.male, // default = male
              );

              // Navigasi ke halaman hasil (ResultPage)
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ResultPage(
                    bmrResult: calc.calculateBMR(),
                    resultText: calc.getResult(),
                    interpretation: calc.getInterpretation(),
                    calorieNeeds: calc.getCalorieNeeds(),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
