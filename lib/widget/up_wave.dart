import 'package:flutter/material.dart';
import '/helper/constants.dart';

class TopWaveClipper_Reversed extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    path.moveTo(size.width, 0);
    path.lineTo(size.width + 14, size.height);

    path.quadraticBezierTo(
      size.width * 0.15,
      size.height * 0.2,
      -size.width * 19,
      size.height * 0.7,
    );

    path.lineTo(0, 0);

    path.close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

// ignore: must_be_immutable
class updoublewave extends StatelessWidget {
  updoublewave({super.key, required this.hight});
  double hight;
  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: TopWaveClipper_Reversed(),
      child: Opacity(
        opacity: 0.3,
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: wavecolor,
            ),
          ),
          height: hight,
          width: double.infinity,
        ),
      ),
    );
  }
}
