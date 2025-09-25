import 'package:admin_doctor_project2/page/login.dart';
import 'package:admin_doctor_project2/widget/backgroundpage.dart';
import 'package:admin_doctor_project2/widget/buttom_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../helper/constants.dart';
import '../provider/shose_Clincsprovider.dart';
import '../provider/signup_provider.dart';
import '../widget/appbar_wedgiet.dart';
import '../widget/shooseclincs_wedgwt.dart';

class ShoseDoctorClincs extends ConsumerStatefulWidget {
  const ShoseDoctorClincs({
    super.key,
    required this.config,
    required this.email,
    required this.password,
    required this.name,
    required this.phone,
    required this.role,
  });

  final String name, phone, email, password, config, role;

  @override
  ConsumerState<ShoseDoctorClincs> createState() => _ShoseDoctorClincsState();
}

class _ShoseDoctorClincsState extends ConsumerState<ShoseDoctorClincs> {
  @override
  void initState() {
    super.initState();
    // تحميل العيادات عند فتح الصفحة
    Future.microtask(() => ref.read(selectClincsProvider).fetchAllClinics());
  }

  @override
  Widget build(BuildContext context) {
    final signupData = ref.watch(Signupfun);
    final clinicsProvider = ref.watch(selectClincsProvider);

    return Scaffold(
      body: Stack(
        children: [
          Backgroundpage(),
          Positioned(
            top: 70,
            left: 20,
            child: AppbarWedgiet(
              textt: "Choose your clinic",
              back: false,
              iconapp: Icons.medical_services,
            ),
          ),
          Positioned(
            top: 130,
            left: 35,
            right: 30,
            child: Column(
              children: [
                Container(
                  height: 500,
                  child: clinicsProvider.isLoading
                      ? const Center(child: CircularProgressIndicator())
                      : ListView.builder(
                          itemCount: clinicsProvider.clinics.length,
                          itemBuilder: (context, index) {
                            final clinic = clinicsProvider.clinics[index];
                            return ShooseclincsWedgwt(
                              name: clinic.name,
                              id: clinic.id,
                            );
                          },
                        ),
                ),
                const SizedBox(height: 30),
                button_widget(
                  textbutton: "Submit",
                  doit: () async {
                    final selectedId = ref.read(selectedClinicProvider);
                    if (selectedId != null) {
                      print("Selected Clinic ID: $selectedId");

                      final response = await signupData.sign_up(
                        name: widget.name,
                        email: widget.email,
                        phone: widget.phone,
                        password: widget.password,
                        configpassword: widget.config,
                        role: widget.role,
                        clincsid: selectedId,
                      );

                      if (response != null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(extractMessage(response.message)),
                          ),
                        );

                        if (response.status == 1) {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (context) => Login()),
                          );
                        }
                      }
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Please select a clinic first"),
                        ),
                      );
                    }
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
