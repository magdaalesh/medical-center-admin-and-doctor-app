import 'package:admin_doctor_project2/helper/constants.dart';
import 'package:flutter/material.dart';

class Usertype extends StatelessWidget {
  Usertype({
    super.key,
    required this.textt,
    this.ontap,
    required this.selecttextt,
    required this.onSelect,
  });
  List textt = [];
  final String selecttextt;
  final Function(String) onSelect;
  var ontap;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: textt.length,
        itemBuilder: (context, index) {
          final role = textt[index];
          final bool isSelected = role == selecttextt;
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: GestureDetector(
              onTap: () => onSelect(role),
              child: Text(
                role,
                style: TextStyle(
                  color: isSelected ? color3 : Colors.black54,
                  fontSize: 16,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
