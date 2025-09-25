import 'package:admin_doctor_project2/helper/constants.dart';
import 'package:admin_doctor_project2/model/user_model.dart';
import 'package:admin_doctor_project2/page/resetpasswod.dart';
import 'package:admin_doctor_project2/provider/reserpassword_provider.dart';
import 'package:admin_doctor_project2/widget/backgroundpage.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

import '../provider/verifycode_provider.dart';
import '../widget/buttom_widget.dart';

final TextEditingController controller = TextEditingController();

class Verifycodepage extends StatelessWidget {
  Verifycodepage({super.key, required this.email});
  String email;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Stack(
          children: [
            Backgroundpage(),
            Positioned(
              top: 300,
              child: SizedBox(
                width: MediaQuery.of(context).size.width,
                child: Consumer(
                  builder: (context, ref, child) {
                    final veryfycodefun = ref.watch(verifycodeprovid);
                    String code = '';
                    return Column(
                      children: [
                        const Text(
                          " Verify Code",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 35,
                            fontWeight: FontWeight.w800,
                            color: color1,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          "we sent a code to your email , please check it ",
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 9,
                            vertical: 22,
                          ),
                          child: PinCodeTextField(
                            length: 6,
                            appContext: context,
                            controller: controller,
                            textStyle: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 30,
                              color: color2,
                            ),
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                            ],
                            cursorColor: color1,
                            enableActiveFill: true,
                            pinTheme: PinTheme(
                              shape: PinCodeFieldShape.box,
                              fieldWidth: 53,
                              fieldHeight: 55,
                              borderRadius: BorderRadius.circular(16),
                              disabledColor: color2,
                              activeColor: color2,
                              inactiveColor: color2,
                              selectedColor: color2,
                              activeFillColor: Colors.white24,
                              borderWidth: 0.05,
                              inactiveFillColor: Colors.white24,
                              selectedFillColor: Colors.white24,
                            ),
                            onChanged: (value) {
                              code = value;
                            },
                          ),
                        ),
                        button_widget(
                          textbutton: "Verify",
                          doit: () async {
                            final code = controller.text.trim();
                            print(code);
                            final response = await veryfycodefun.checkcode(
                              code: code,
                              email: email,
                            );
                            if (response != null) {
                              if (response.State == 1) {
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        Resetpasswod(code: code),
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
                        const SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text(" Didn’t receive the code?"),
                            GestureDetector(
                              onTap: () async {
                                final response = await veryfycodefun.resendCode(
                                  email: email,
                                );
                                if (response != null) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        extractMessage(response.mass),
                                      ),
                                    ),
                                  );
                                }
                              },
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    "Resend",
                                    style: TextStyle(
                                      color: color3,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  Container(
                                    width: 45,
                                    height: 1,
                                    color: color3,
                                  ),
                                ],
                              ),
                            ),
                          ],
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
