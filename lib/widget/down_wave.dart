import 'package:flutter/material.dart';
import '../helper/constants.dart';

class UpsideDownWaveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();

    path.moveTo(size.width, size.height);

    path.lineTo(size.width + 14, size.height * 0.5);

    path.quadraticBezierTo(
      size.width * 0.15,
      size.height * 1.9,
      -size.width * 19,
      size.height * 0.35,
    );

    path.lineTo(0, size.height);

    path.close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

// ignore: must_be_immutable
class DownWave extends StatelessWidget {
  DownWave({super.key, required this.hight});
  double hight;
  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: UpsideDownWaveClipper(),
      child: Opacity(
        opacity: 0.3,
        child: Container(
          height: hight,
          width: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: wavecolor,
            ),
          ),
        ),
      ),
    );
  }
}
