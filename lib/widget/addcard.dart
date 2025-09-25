import 'package:admin_doctor_project2/helper/constants.dart';
import 'package:flutter/material.dart';

class Addcard extends StatelessWidget {
  var padding, ontap;
  String text;
  IconData preIcon;

  Addcard({super.key, required this.text, required this.preIcon, this.padding});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ontap,
      child: Container(
        padding:
            padding ?? const EdgeInsets.symmetric(horizontal: 12, vertical: 20),
        decoration: BoxDecoration(
          border: Border.all(color: color1),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            const SizedBox(width: 6),
            Icon(preIcon, color: color2, size: 20),
            const SizedBox(width: 10),
            Text(
              text,
              style: const TextStyle(
                color: color1,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
