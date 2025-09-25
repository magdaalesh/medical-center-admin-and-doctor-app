import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:admin_doctor_project2/page/medical_record.dart';
import 'package:admin_doctor_project2/widget/appbar_wedgiet.dart';
import 'package:admin_doctor_project2/widget/backgroundpage.dart';
import '../helper/constants.dart';
import 'package:admin_doctor_project2/provider/showallpatient.dart';

class Showallpatient extends ConsumerStatefulWidget {
  const Showallpatient({super.key});

  @override
  ConsumerState<Showallpatient> createState() => _ShowallpatientState();
}

class _ShowallpatientState extends ConsumerState<Showallpatient> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(sowprovider).fetchPatients();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Backgroundpage(),

          Positioned(
            top: 80,
            left: 0,
            right: 0,
            child: AppbarWedgiet(textt: "All Patient", back: true),
          ),

          Positioned(
            top: 110,
            left: 25,
            right: 20,
            bottom: 20,
            child: Consumer(
              builder: (context, ref, child) {
                final provider = ref.watch(sowprovider);

                if (provider.loading) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (provider.error != null) {
                  return Center(
                    child: Text(
                      "error: ${provider.error}",
                      style: const TextStyle(color: Colors.red),
                    ),
                  );
                }

                if (provider.patients.isEmpty) {
                  return const Center(child: Text("no patient"));
                }

                return ListView.builder(
                  itemCount: provider.patients.length,
                  itemBuilder: (context, index) {
                    final patient = provider.patients[index];
                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                MedicalRecordPage(id: patient.id),
                          ),
                        );
                      },
                      child: Container(
                        margin: const EdgeInsets.all(8),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(color: color1),
                          color: Colors.white60,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.2),
                              spreadRadius: 2,
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.person, color: color1, size: 22),
                            const SizedBox(width: 20),
                            Text(
                              patient.patientName,
                              style: const TextStyle(
                                color: color1,
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),
                            const Spacer(),
                            const Icon(
                              Icons.arrow_forward_ios_rounded,
                              color: color1,
                              size: 18,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
