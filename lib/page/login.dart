import 'package:admin_doctor_project2/helper/constants.dart';
import 'package:admin_doctor_project2/page/Sighnup.dart';
import 'package:admin_doctor_project2/page/enter-email.dart';
import 'package:admin_doctor_project2/page/homepage.dart';
import 'package:admin_doctor_project2/page/nav.dart';
import 'package:admin_doctor_project2/widget/buttom_widget.dart';

import 'package:admin_doctor_project2/widget/text_filed_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../provider/login_provider.dart';
import '../widget/backgroundpage.dart';

class Login extends ConsumerWidget {
  const Login({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedAccount = ref.watch(selectedAccountProvider);
    final funlog = ref.watch(loginfun);
    String email = '', pass = '';

    return Scaffold(
      body: SingleChildScrollView(
        child: Stack(
          children: [
            const Backgroundpage(),
            Positioned(
              top: 130,
              left: 90,
              child: Image.asset("assets/image/image.png", height: 180),
            ),
            Positioned(
              top: 300,
              left: 140,
              child: Text(
                "Login",
                style: TextStyle(
                  color: color1,
                  fontSize: 32,
                  fontWeight: FontWeight.w900,
                  shadows: [
                    Shadow(
                      blurRadius: 0,
                      offset: const Offset(0.5, 0.5),
                      color: color1,
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              top: 360,
              child: SizedBox(
                width: MediaQuery.of(context).size.width,
                child: Column(
                  children: [
                    text_filed_widget(
                      hinttextt: "Email",
                      preIcons: Icons.email,
                      onchange: (val) {
                        email = val;
                      },
                    ),

                    text_filed_widget(
                      hinttextt: "password",
                      onchange: (val) {
                        pass = val;
                      },
                      preIcons: Icons.lock,
                      obscureText: funlog.isPasswordVisible,
                      sufficon: IconButton(
                        onPressed: () => funlog.togglePasswordVisibility(),
                        icon: Icon(funlog.passwordIcon, color: color2),
                      ),
                    ),

                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text(
                          "    you dont have account then click here to ",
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
                                builder: (context) => const Sighnup(),
                              ),
                            );
                          },
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                " Sign up",
                                style: TextStyle(
                                  color: color3,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Container(width: 50, height: 1, color: color3),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 25),

                    button_widget(
                      textbutton: "Login",
                      doit: () async {
                        print("okkkkk");
                        var response = await funlog.login(
                          email: email,
                          password: pass,
                        );
                        if (response != null) {
                          if (response.status == 1) {
                            if (response.data?.roles.first.name == "doctor") {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => Homepage(),
                                ),
                              );
                            } else if (response.data?.roles.first.name ==
                                "admin") {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(builder: (context) => nav()),
                              );
                            }
                          }
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(extractMessage(response.message)),
                            ),
                          );
                        }
                      },
                    ),
                    SizedBox(height: 9),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (Builder) => const Enter_email(),
                          ),
                        );
                      },

                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Text(
                            "Forget Password?",
                            style: TextStyle(
                              color: color3,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Container(width: 115, height: 1, color: color3),
                        ],
                      ),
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
