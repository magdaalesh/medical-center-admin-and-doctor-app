import 'package:flutter/material.dart';

import '../helper/constants.dart';

class dropdown_widget extends StatelessWidget {
  dropdown_widget({
    super.key,
    required this.hinttextt,
    required this.preIcons,
    required this.items,
    this.value,
    this.onChanged,
  });

  final String hinttextt;
  final IconData preIcons;
  final List<String> items;
  final String? value;
  final void Function(String?)? onChanged;

  @override
  Widget build(BuildContext context) {
    return InputDecorator(
      decoration: InputDecoration(
        prefixIcon: Icon(preIcons, color: color3),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide(color: color1),
        ),
        contentPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 16),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          hint: Text(
            hinttextt,
            style: TextStyle(color: color1, fontWeight: FontWeight.w700),
          ),
          isExpanded: true,
          icon: Icon(Icons.arrow_drop_down, color: color3),
          items: items.map((String item) {
            return DropdownMenuItem<String>(value: item, child: Text(item));
          }).toList(),
          onChanged: onChanged,
          dropdownColor: Colors.white,
          iconSize: 25,
          elevation: 10,
          itemHeight: 60,
        ),
      ),
    );
  }
}
