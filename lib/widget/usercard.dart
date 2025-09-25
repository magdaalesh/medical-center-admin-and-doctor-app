import 'package:admin_doctor_project2/helper/constants.dart';
import 'package:flutter/material.dart';

class Usercard extends StatelessWidget {
  Usercard({
    super.key,

    required this.id,
    required this.name,
    required this.listicon,
    required this.icon1,
    required this.isdctor,
    this.icon2,
    this.onpress,
    this.email,
    this.doing,
  });
  String? name, id, email, doing;
  bool listicon, isdctor;
  IconData icon1;

  var icon2, onpress;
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

                Row(
                  children: [
                    SizedBox(width: 30),
                    Text(
                      !isdctor ? "Email:" : "",
                      style: TextStyle(
                        color: color1,
                        fontSize: 12,

                        fontFamily: "Jacques Francois",
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      !isdctor ? email! : doing!,
                      style: TextStyle(
                        fontSize: 12,
                        fontFamily: "Jacques Francois",
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        Positioned(
          right: listicon == true ? 0 : 5,
          top: listicon == true ? 5 : 10,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.start,

            children: [
              Material(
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
              if (listicon ||isdctor) icon2,
            ],
          ),
        ),
      ],
    );
  }
}
