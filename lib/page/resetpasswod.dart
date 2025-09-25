import 'package:admin_doctor_project2/helper/constants.dart';
import 'package:admin_doctor_project2/page/login.dart';
import 'package:admin_doctor_project2/provider/reserpassword_provider.dart';
import 'package:admin_doctor_project2/widget/backgroundpage.dart';
import 'package:admin_doctor_project2/widget/buttom_widget.dart';
import 'package:admin_doctor_project2/widget/text_filed_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart';

class Resetpasswod extends ConsumerWidget {
  Resetpasswod({super.key, required this.code});
  String code;
  final passController = TextEditingController();
  final configController = TextEditingController();
  @override
  Widget build(BuildContext context, ref) {
    final resetdata = ref.watch(resetproviderfun);
    String pass = '', config = '';
    return Scaffold(
      body: SingleChildScrollView(
        child: Stack(
          children: [
            Backgroundpage(),
            Positioned(
              top: 280,
              child: SizedBox(
                width: MediaQuery.of(context).size.width,
                child: Column(
                  children: [
                    const Text(
                      " Reset password",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 35,
                        fontWeight: FontWeight.w800,
                        color: color1,
                      ),
                    ),
                    const SizedBox(height: 16),
                    text_filed_widget(
                      hinttextt: "Password",
                      preIcons: Icons.lock,
                      onchange: (value) {
                        pass = value;
                      },
                      controller: passController,
                      obscureText: !resetdata.isVisible("password"),
                      sufficon: IconButton(
                        onPressed: () {
                          resetdata.toggleVisibility("password");
                        },
                        icon: Icon(
                          resetdata.getIcon("password"),
                          color: color2,
                        ),
                      ),
                    ),
                    text_filed_widget(
                      onchange: (value) {
                        config = value;
                      },
                      controller: configController,
                      hinttextt: "Config Password",
                      obscureText: !resetdata.isVisible("confirmPassword"),
                      preIcons: Icons.lock,
                      sufficon: IconButton(
                        onPressed: () {
                          resetdata.toggleVisibility("confirmPassword");
                        },
                        icon: Icon(
                          resetdata.getIcon("confirmPassword"),
                          color: color2,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    button_widget(
                      textbutton: "Submit",
                      doit: () async {
                        final pass = passController.text.trim();
                        final config = configController.text.trim();
                        print("pass : $pass , config : $config");
                        final response = await resetdata.resetpassword(
                          code: code,
                          password: pass,
                          config: config,
                        );
                        if (response!.State == 1) {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const Login(),
                            ),
                          );
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(extractMessage(response.mass)),
                            ),
                          );
                        }
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
