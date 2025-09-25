import 'package:admin_doctor_project2/helper/constants.dart';

import 'package:admin_doctor_project2/provider/enter_email_provider.dart';
import 'package:admin_doctor_project2/widget/backgroundpage.dart'
    show Backgroundpage;
import 'package:admin_doctor_project2/widget/buttom_widget.dart';
import 'package:admin_doctor_project2/widget/text_filed_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'verifycode.dart';

class Enter_email extends StatelessWidget {
  const Enter_email({super.key});

  @override
  Widget build(BuildContext context) {
    String email = '';
    return Scaffold(
      body: SingleChildScrollView(
        child: Stack(
          children: [
            Backgroundpage(),
            Positioned(
              top: 300,
              child: Container(
                width: MediaQuery.of(context).size.width,
                child: Consumer(
                  builder: (context, ref, child) {
                    final enteremailfun = ref.watch(enteremail);

                    return Column(
                      children: [
                        const Text(
                          " Forget Password",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 35,
                            fontWeight: FontWeight.w800,
                            color: color1,
                          ),
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          "Dont worry, we have got your back \n Just enter your email address and well send you a\n code to reset your password.",
                          textAlign: TextAlign.center,
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                        const SizedBox(height: 16),

                        text_filed_widget(
                          hinttextt: "Email",
                          preIcons: Icons.email,
                          onchange: (value) {
                            email = value;
                          },
                        ),

                        const SizedBox(height: 16),
                        button_widget(
                          textbutton: "Submit",
                          doit: () async {
                            final response = await enteremailfun.forgetpassword(
                              email: email,
                            );
                            if (response != null) {
                              if (response.State == 1) {
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        Verifycodepage(email: email),
                                  ),
                                );
                              }
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(extractMessage(response.mass)),
                                ),
                              );
                            }
                          },
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
