import 'package:admin_doctor_project2/helper/constants.dart';
import 'package:flutter/material.dart';

class AppbarWedgiet extends StatelessWidget {
  AppbarWedgiet({
    super.key,
    required this.textt,
    this.back = true,
    this.sufficonshow = false,
    this.iconapp,
    this.iconsuff,
    this.onpress,
  });
  String textt;
  bool back, sufficonshow;
  IconData? iconapp;
  var iconsuff;
  var onpress;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(width: 20),
        back == true
            ? IconButton(
                icon: Icon(
                  Icons.arrow_back_ios_new,
                  size: 20,
                  color: Colors.black,
                ),
                onPressed: () {
                  Navigator.pop(context);
                },
              )
            : Icon(iconapp, size: 25, color: Colors.black),
        Text(
          " $textt",
          style: TextStyle(fontSize: 19, fontWeight: FontWeight.w700),
        ),
        SizedBox(width: 150),
        if (sufficonshow)
          IconButton(onPressed: onpress, icon: Icon(iconsuff), color: color1),
      ],
    );
  }
}
