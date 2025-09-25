import 'dart:ui';

import 'package:flutter/material.dart';

String url = "https://882003b88ae0.ngrok-free.app";
// String url = "http://192.168.137.223:8000";
String baseurl = "$url/api/";

const List<Color> wavecolor = [
  Color(0xFF366359),
  Color(0xFF5AA494),
  Color(0xFF66BBA8),
  Color(0xFF6EC9B5),
];
const Color color1 = Color(0xFF366359);
const Color color2 = Color(0xff5CA594);
const Color color3 = Color.fromARGB(255, 82, 157, 140);

//function constant
void showcustomdialoge(var context, String title, var body, var onpress) {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(title, textAlign: TextAlign.center),
      content: body,
      actions: [
        TextButton(
          child: Text(
            "OK",
            style: TextStyle(color: color1, fontWeight: FontWeight.bold),
          ),
          onPressed: onpress,
        ),
      ],
    ),
  );
}

//extract massege
String extractMessage(dynamic message) {
  if (message is String) {
    return message;
  } else if (message is Map<String, dynamic>) {
    return message.values.join('\n');
  } else {
    return "Unknown error occurred.";
  }
}
