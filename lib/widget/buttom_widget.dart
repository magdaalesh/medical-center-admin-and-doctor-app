import 'package:flutter/material.dart';
import '/helper/constants.dart';


class button_widget extends StatelessWidget {
  button_widget({super.key, required this.textbutton, this.doit});
  VoidCallback? doit;
  String textbutton;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: doit,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 55),
        height: 55,
        decoration: BoxDecoration(
          color: color1,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Center(
          child: Text(
            textbutton,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              shadows: [
                Shadow(
                  blurRadius: 0,
                  
                  offset: Offset(0.7, 0.7),
                  color: Colors.white,
                ),
              ],
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
