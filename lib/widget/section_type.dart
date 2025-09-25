import 'package:admin_doctor_project2/helper/constants.dart';
import 'package:flutter/material.dart';

class SectionType extends StatelessWidget {
  SectionType({
    super.key,
    required this.textt,
    this.ontap,
    required this.color,
    this.fontWeight,
  });
  var fontWeight;
  var color, ontap;
  String textt;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: GestureDetector(
        onTap: ontap,
        child: Text(
          textt,
          style: TextStyle(
            color: color,
            fontSize: 16,
            fontWeight: fontWeight != null ? fontWeight : FontWeight.normal,
          ),
        ),
      ),
    );
  }
}
