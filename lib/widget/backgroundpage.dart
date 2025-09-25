import '/widget/up_wave.dart';
import '/widget/down_wave.dart';
import 'package:flutter/material.dart';

class Backgroundpage extends StatelessWidget {
  const Backgroundpage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        updoublewave(hight: 270),
        SizedBox(height: 272),
        DownWave(hight: 230),
      ],
    );
  }
}
