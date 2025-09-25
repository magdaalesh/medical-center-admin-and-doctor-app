import 'dart:io';
import 'package:admin_doctor_project2/helper/api.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../helper/constants.dart';
import '../helper/imagehelper.dart';
import '../provider/mediaclrecordprovider.dart';
import '../widget/appbar_wedgiet.dart';
import '../widget/backgroundpage.dart';

class MedicalRecordPage extends ConsumerStatefulWidget {
  final int id;
  const MedicalRecordPage({super.key, required this.id});

  @override
  ConsumerState<MedicalRecordPage> createState() => _MedicalRecordPageState();
}

class _MedicalRecordPageState extends ConsumerState<MedicalRecordPage> {
  File? imagee;
  final ImageHelper _imageHelper = ImageHelper();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(MedicalRecordProvider).getPatientRecord(id: widget.id);
    });
  }

  api_helper api = api_helper();
  Future<void> _Uploadeprescriptions() async {
    final picked = await _imageHelper.pickFromCamera();
    if (picked == null) return;

    setState(() => imagee = picked);

    final provider = ref.read(MedicalRecordProvider);
    final success = await api.uploadImage(
      file: imagee!,
      url: "doctor/patients/${provider.data.id}/prescriptions",
      fieldName: "image",
    );

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(success ? "Upload successful" : "Upload failed")),
    );

    if (success) {
      await provider.getPatientRecord(id: widget.id);
    }
  }

  Future<void> _Uploadediagounosis() async {
    final picked = await _imageHelper.pickFromCamera();
    if (picked == null) return;

    setState(() => imagee = picked);

    final provider = ref.read(MedicalRecordProvider);
    final success = await api.uploadImage(
      file: imagee!,
      url: "doctor/patients/${provider.data.id}/diagnosis",
      fieldName: "image",
    );

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(success ? "Upload successful" : "Upload failed")),
    );

    if (success) {
      await provider.getPatientRecord(id: widget.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = ref.watch(MedicalRecordProvider);

    return Scaffold(
      body: SingleChildScrollView(
        child: Stack(
          children: [
            const Backgroundpage(),
            Positioned(
              top: 70,
              left: 0,
              right: 0,
              child: AppbarWedgiet(textt: "Medical Record", back: true),
            ),
            Positioned(
              top: 120,
              left: 16,
              right: 16,
              bottom: 0,
              child: provider.isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : provider.data.id == 0
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 250.0),
                        child: Text(
                          "No medical record for this number!",
                          style: TextStyle(
                            fontSize: 18,
                            color: color1,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    )
                  : SingleChildScrollView(
                      child: Container(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(Icons.person, color: color1),
                                const SizedBox(width: 10),
                                Text(
                                  "Personal Info",
                                  style: TextStyle(
                                    color: color1,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Text("Medical Record #: ${provider.data.id}"),
                            SizedBox(height: 10),
                            Text("Age: ${provider.data.age ?? '--'}"),
                            SizedBox(height: 10),
                            Text("Gender: ${provider.data.gender ?? '--'}"),
                            SizedBox(height: 10),
                            const Divider(height: 32),

                            Row(
                              children: [
                                Icon(Icons.medical_information, color: color1),
                                const SizedBox(width: 10),
                                Text(
                                  "Medical Info",
                                  style: TextStyle(
                                    color: color1,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Text(
                              "Diseases: ${provider.data.permanentDiseases ?? '--'}",
                            ),
                            SizedBox(height: 10),
                            Text(
                              "Drugs: ${provider.data.permanentDrugs ?? '--'}",
                            ),
                            SizedBox(height: 10),
                            Text(
                              "Previous Surgery: ${provider.data.previousSurgeries ?? '--'}",
                            ),
                            SizedBox(height: 10),
                            Row(
                              children: [
                                Text("medical diagnosis: "),
                                Spacer(),
                                IconButton(
                                  onPressed: _Uploadediagounosis,
                                  icon: Icon(
                                    Icons.add_circle_outline,
                                    color: color1,
                                  ),
                                ),
                              ],
                            ),
                            (provider.data.medical_diagnosis != null &&
                                        provider
                                            .data
                                            .medical_diagnosis!
                                            .isNotEmpty ||
                                    provider.data.medical_diagnosis != "")
                                ? Image.network(
                                    "$url/${provider.data.medical_diagnosis}",
                                    width: 120,
                                    height: 120,
                                  )
                                : Text(
                                    "No diagnosis yet",
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: color1,
                                      fontStyle: FontStyle.italic,
                                    ),
                                  ),

                            const Divider(height: 32),

                            Row(
                              children: [
                                Icon(Icons.file_copy, color: color1),
                                const SizedBox(width: 10),
                                Text(
                                  "Prescriptions",
                                  style: TextStyle(
                                    color: color1,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                                Spacer(),
                                IconButton(
                                  onPressed: _Uploadeprescriptions,
                                  icon: Icon(
                                    Icons.add_a_photo_rounded,
                                    color: color1,
                                  ),
                                  iconSize: 25,
                                ),
                              ],
                            ),
                            const SizedBox(height: 20),
                            Center(
                              child:
                                  provider.data.prescriptions != null &&
                                      provider.data.prescriptions!.isNotEmpty
                                  ? Image.network(
                                      "$url/${provider.data.prescriptions!}",
                                      width: 150,
                                      height: 150,
                                    )
                                  : Padding(
                                      padding: const EdgeInsets.only(top: 50.0),
                                      child: Text(
                                        "No prescriptions yet",
                                        style: TextStyle(
                                          fontSize: 18,
                                          color: color1,
                                        ),
                                      ),
                                    ),
                            ),
                          ],
                        ),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
