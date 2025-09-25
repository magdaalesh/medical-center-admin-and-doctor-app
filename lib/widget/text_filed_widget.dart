import 'package:admin_doctor_project2/page/verifycode.dart';
import 'package:flutter/material.dart';
import '/helper/constants.dart';

class text_filed_widget extends StatelessWidget {
  text_filed_widget({
    super.key,
    required this.hinttextt,
    required this.preIcons,
    this.sufficon,
    this.onchange,
    this.obscureText = false,
    this.padding,
    this.controller
  });
  String hinttextt;
  IconData preIcons;
  var sufficon, onchange;
  bool obscureText;
  var padding;
  var controller;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding ?? EdgeInsets.symmetric(horizontal: 32, vertical: 12),
      child: TextField(
        controller: controller,
        cursorColor: color1,
        onChanged: onchange,
        obscureText: obscureText,
        decoration: InputDecoration(
          fillColor: color1,
          border: border(),
          enabledBorder: border(),
          focusedBorder: border(),
          hintText: hinttextt,
          hintStyle: const TextStyle(
            color: color1,
            fontWeight: FontWeight.w700,
          ),
          contentPadding: EdgeInsets.zero,
          prefixIcon: Icon(preIcons, color: color2),
          suffixIcon: sufficon,
        ),
      ),
    );
  }
}

OutlineInputBorder border() {
  return OutlineInputBorder(
    borderRadius: BorderRadius.circular(18),
    borderSide: BorderSide(color: color1),
  );
}
