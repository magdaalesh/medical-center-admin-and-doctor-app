import 'package:admin_doctor_project2/helper/constants.dart';
import 'package:admin_doctor_project2/page/chosedoctorclincs.dart';
import 'package:admin_doctor_project2/page/login.dart';
import 'package:admin_doctor_project2/provider/signup_provider.dart';
import 'package:admin_doctor_project2/widget/backgroundpage.dart';
import 'package:admin_doctor_project2/widget/buttom_widget.dart';
import 'package:admin_doctor_project2/widget/dropmenu_widget.dart';
import 'package:admin_doctor_project2/widget/text_filed_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class Sighnup extends StatelessWidget {
  const Sighnup({super.key});

  @override
  Widget build(BuildContext context) {
    String email = '', name = '', pass = '', config = "", phone = "";
    return Scaffold(
      body: SingleChildScrollView(
        child: Stack(
          children: [
            Backgroundpage(),
            Positioned(
              top: 100,
              child: Consumer(
                builder: (context, ref, child) {
                  final signupdata = ref.watch(Signupfun);
                  final selectedAccount = ref.watch(selectedAccountProvider);
                  return Container(
                    width: MediaQuery.of(context).size.width,
                    child: Column(
                      children: [
                        const Text(
                          " Sign up",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 35,
                            fontWeight: FontWeight.w800,
                            shadows: [
                              Shadow(
                                blurRadius: 0,
                                offset: Offset(0.7, 0.7),
                                color: color1,
                              ),
                            ],
                            color: color1,
                          ),
                        ),
                        const SizedBox(height: 20),
                        Container(
                          height: 50,
                          width: 300,
                          child: dropdown_widget(
                            hinttextt: "your acount is:",
                            preIcons: Icons.person_2,
                            items: const ["doctor", "admin"],
                            value: selectedAccount,
                            onChanged: (String? newValue) {
                              ref.read(selectedAccountProvider.notifier).state =
                                  newValue;
                            },
                          ),
                        ),
                        const SizedBox(height: 9),
                        text_filed_widget(
                          hinttextt: "Name",
                          preIcons: Icons.person_2,
                          onchange: (value) {
                            name = value;
                          },
                        ),
                        text_filed_widget(
                          hinttextt: "Email",
                          preIcons: Icons.email,
                          onchange: (value) {
                            email = value;
                          },
                        ),
                        text_filed_widget(
                          hinttextt: "Phone",
                          preIcons: Icons.phone,
                          onchange: (value) {
                            phone = value;
                          },
                        ),
                        text_filed_widget(
                          hinttextt: "Password",
                          preIcons: Icons.lock,
                          obscureText: !signupdata.isVisible("password"),
                          onchange: (value) {
                            pass = value;
                          },
                          sufficon: IconButton(
                            onPressed: () {
                              signupdata.toggleVisibility("password");
                            },
                            icon: Icon(
                              signupdata.getIcon("password"),
                              color: color2,
                            ),
                          ),
                        ),
                        text_filed_widget(
                          hinttextt: "Config Password",
                          obscureText: !signupdata.isVisible("confirmPassword"),
                          preIcons: Icons.lock,
                          onchange: (value) {
                            config = value;
                          },
                          sufficon: IconButton(
                            onPressed: () {
                              signupdata.toggleVisibility("confirmPassword");
                            },
                            icon: Icon(
                              signupdata.getIcon("confirmPassword"),
                              color: color2,
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Row(
                          // mainAxisSize: MainAxisSize.min, // يمنع التمدد الزائد
                          children: [
                            const Text(
                              "                  you already have an accountthen click  ",
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => Login(),
                                  ),
                                );
                              },
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    " Login",
                                    style: TextStyle(
                                      color: color3,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  Container(
                                    width: 40,
                                    height: 1,
                                    color: color3,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 30),
                        button_widget(
                          textbutton: "Sign up",
                          doit: () async {
                            if (selectedAccount == "doctor") {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ShoseDoctorClincs(
                                    config: config,
                                    email: email,
                                    name: name,
                                    password: pass,
                                    phone: phone,
                                    role: selectedAccount!,
                                  ),
                                ),
                              );
                            } else {
                              final response = await signupdata.sign_up(
                                name: name,
                                email: email,
                                phone: phone,
                                password: pass,
                                configpassword: config,
                                role: selectedAccount!,
                              );
                              if (response != null) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      extractMessage(response.message),
                                    ),
                                  ),
                                );
                                if (response.status == 1) {
                                  Navigator.pushReplacement(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => Login(),
                                    ),
                                  );
                                }
                              }
                            }
                          },
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
