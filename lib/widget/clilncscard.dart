import 'package:admin_doctor_project2/helper/constants.dart';
import 'package:flutter/material.dart';

class Clilncscard extends StatelessWidget {
  Clilncscard({
    super.key,
    required this.id,
    required this.name,

    required this.icon1,

    this.onpress,
  });
  String? name, id;

  IconData icon1;

  var onpress;
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: 300,

          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: color1.withOpacity(0.3),
                offset: Offset(0, 4),
                spreadRadius: 1,
                blurRadius: 5,
              ),
            ],
            borderRadius: BorderRadius.circular(9),
          ),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 9),
                Row(
                  children: [
                    Text(
                      "#$id",
                      style: TextStyle(
                        fontFamily: "Jacques Francois",
                        fontWeight: FontWeight.w700,
                        color: color1,
                      ),
                    ),
                    SizedBox(width: 15),
                    Text(
                      "$name",
                      style: TextStyle(
                        fontFamily: "Jacques Francois",
                        fontWeight: FontWeight.w700,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 9),
              ],
            ),
          ),
        ),
        Positioned(
          right: 5,
          top: 10,
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(20),
              onTap: onpress,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Icon(icon1, color: color2, size: 20),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
