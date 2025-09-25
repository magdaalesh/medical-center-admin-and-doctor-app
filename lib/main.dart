import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '/helper/constants.dart';

import 'page/login.dart';

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        bottomSheetTheme: BottomSheetThemeData(
          backgroundColor: Colors.white.withOpacity(0.85),
        ),
        dialogTheme: DialogThemeData(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          backgroundColor: Colors.white.withOpacity(0.85),
          titleTextStyle: TextStyle(
            fontWeight: FontWeight.bold,
            color: color3,
            fontSize: 20,
          ),
          contentTextStyle: TextStyle(
            color: Colors.black45,
            fontSize: 13,
            height: 2,
          ),
        ),
        snackBarTheme: SnackBarThemeData(
          backgroundColor: Colors.white.withOpacity(0.3),
          contentTextStyle: TextStyle(
            color: color1,
            fontWeight: FontWeight.bold,
            fontSize: 12,
          ),
          // shape: RoundedRectangleBorder(
          //   borderRadius: BorderRadius.circular(10),
          // ),
          elevation: 5,
        ),
      ),
      home: Login(),
      // home:post_try_example() ,
      // routes:,
    );
  }
}
