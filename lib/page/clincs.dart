import 'dart:io';
import 'package:admin_doctor_project2/helper/constants.dart';
import 'package:admin_doctor_project2/widget/appbar_wedgiet.dart';
import 'package:admin_doctor_project2/widget/backgroundpage.dart';
import 'package:admin_doctor_project2/widget/clilncscard.dart';
import 'package:admin_doctor_project2/widget/section_type.dart';
import 'package:admin_doctor_project2/widget/text_filed_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import '../model/section_data.dart';
import '../provider/section_provider.dart';

final selectedDepartmentProvider = StateProvider<Department?>((ref) => null);

class Clincs extends ConsumerStatefulWidget {
  const Clincs({super.key});

  @override
  ConsumerState<Clincs> createState() => _ClincsState();
}

class _ClincsState extends ConsumerState<Clincs> {
  File? selectedImage;
  File? selectedDeptImage;
  String? clincsname;
  String? departmentName;
  Department? selectedDropdownDept;

  @override
  Widget build(BuildContext context) {
    final clincsData = ref.watch(sectionfun);
    final selectedDepartment = ref.watch(selectedDepartmentProvider);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!clincsData.isLoading && clincsData.departments.isEmpty) {
        ref.read(sectionfun.notifier).fetchData();
      }

      if (!clincsData.isLoading &&
          clincsData.departments.isNotEmpty &&
          selectedDepartment == null) {
        ref.read(selectedDepartmentProvider.notifier).state =
            clincsData.departments[0];

        ref
            .read(sectionfun.notifier)
            .fetchclincs(id: clincsData.departments[0].id);
      }
    });

    final screenHeight = MediaQuery.of(context).size.height;
    final topOffset = 140.0;
    final bottomOffset = 80.0;

    final clinicsListHeight = screenHeight - topOffset - bottomOffset - 60;

    return Scaffold(
      body: Stack(
        children: [
          const Backgroundpage(),
          Positioned(
            top: 70,
            left: 20,
            child: AppbarWedgiet(
              textt: "Section",
              back: false,
              iconapp: Icons.medical_services_rounded,
              onpress: () {
                showDialog(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    title: const Text(
                      "What do you want to manage?",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    content: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            minimumSize: const Size(double.infinity, 45),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onPressed: () {
                            showcustomdialoge(
                              context,
                              "Add Department",
                              Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(
                                    height: 55,
                                    child: text_filed_widget(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 5,
                                      ),
                                      onchange: (value) {
                                        departmentName = value;
                                      },
                                      hinttextt: "Department name",
                                      preIcons: Icons.medical_services,
                                    ),
                                  ),
                                  const SizedBox(height: 15),

                                  ElevatedButton.icon(
                                    onPressed: () async {
                                      final picker = ImagePicker();
                                      final picked = await picker.pickImage(
                                        source: ImageSource.gallery,
                                      );

                                      if (picked != null) {
                                        setState(() {
                                          selectedDeptImage = File(picked.path);
                                        });
                                      }
                                    },
                                    icon: const Icon(
                                      Icons.photo_library,
                                      color: color1,
                                    ),
                                    label: const Text(
                                      "             Choose Image          ",
                                      style: TextStyle(color: color1),
                                    ),
                                  ),
                                ],
                              ),
                              () async {
                                print(selectedDeptImage);
                                if (departmentName != null) {
                                  final res = await ref
                                      .read(sectionfun.notifier)
                                      .adddepartement(
                                        name: departmentName!,
                                        image: selectedDeptImage,
                                      );
                                  departmentName = '';
                                  selectedDeptImage = null;
                                  if (res) {
                                    print("$departmentName  kjghgf");
                                    Navigator.pop(context);
                                  }
                                }
                              },
                            );
                          },
                          icon: const Icon(Icons.list_alt, color: color1),
                          label: const Text(
                            "Sections",
                            style: TextStyle(color: color1),
                          ),
                        ),
                        const SizedBox(height: 12),

                        // زر إضافة عيادة
                        ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            minimumSize: const Size(double.infinity, 45),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onPressed: () {
                            showcustomdialoge(
                              context,
                              "Add Clinic",
                              Consumer(
                                builder: (context, ref, child) {
                                  final clincsData = ref.watch(sectionfun);

                                  return Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      text_filed_widget(
                                        onchange: (value) {
                                          clincsname = value;
                                        },
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 5,
                                          vertical: 5,
                                        ),
                                        hinttextt: "Clinic name",
                                        preIcons: Icons.medical_information,
                                      ),
                                      const SizedBox(height: 15),

                                      DropdownButtonFormField<Department>(
                                        value: selectedDropdownDept,
                                        isExpanded: true,
                                        decoration: InputDecoration(
                                          labelText: "Select Section",
                                          prefixIcon: const Icon(
                                            Icons.medical_services,
                                            color: color1,
                                          ),
                                          border: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(
                                              12,
                                            ),
                                          ),
                                        ),
                                        items: clincsData.departments.map((
                                          dept,
                                        ) {
                                          return DropdownMenuItem(
                                            value: dept,
                                            child: Text(dept.name),
                                          );
                                        }).toList(),
                                        onChanged: (val) {
                                          setState(() {
                                            selectedDropdownDept = val;
                                          });
                                        },
                                      ),
                                      const SizedBox(height: 15),

                                      ElevatedButton.icon(
                                        onPressed: () async {
                                          final picker = ImagePicker();
                                          final picked = await picker.pickImage(
                                            source: ImageSource.gallery,
                                          );

                                          if (picked != null) {
                                            setState(() {
                                              selectedImage = File(picked.path);
                                            });
                                          }
                                        },
                                        icon: const Icon(
                                          Icons.photo_library,
                                          color: color1,
                                        ),
                                        label: const Text(
                                          "             Choose Image          ",
                                          style: TextStyle(color: color1),
                                        ),
                                      ),
                                    ],
                                  );
                                },
                              ),
                              () async {
                                if (clincsname != null &&
                                    selectedDropdownDept != null) {
                                  await ref
                                      .read(sectionfun.notifier)
                                      .addClinc(
                                        name: clincsname!,
                                        sectionId: selectedDropdownDept!.id,
                                        image: selectedImage,
                                      );
                                  selectedImage = null;
                                  clincsname = '';

                                  Navigator.pop(context);
                                }
                              },
                            );
                          },
                          icon: const Icon(Icons.local_hospital, color: color1),
                          label: const Text(
                            "Clinics",
                            style: TextStyle(color: color1),
                          ),
                        ),
                      ],
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(ctx),
                        child: const Text(
                          "Cancel",
                          style: TextStyle(color: color1),
                        ),
                      ),
                    ],
                  ),
                );
              },
              iconsuff: Icons.add,
              sufficonshow: true,
            ),
          ),

          // قائمة الأقسام والعيادات
          Positioned(
            top: topOffset,
            left: 35,
            right: 30,
            bottom: bottomOffset,
            child: SizedBox(
              width: MediaQuery.of(context).size.width,
              child: clincsData.isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : clincsData.departments.isEmpty
                  ? const Center(child: Text("No data in departments"))
                  : selectedDepartment == null
                  ? const Center(child: Text("Doesn't send any request"))
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: 50,
                          child: ListView.builder(
                            padding: EdgeInsets.zero,
                            itemCount: clincsData.departments.length,
                            scrollDirection: Axis.horizontal,
                            itemBuilder: (context, index) {
                              final depart = clincsData.departments[index];
                              final currentSelected = selectedDepartment;

                              return SectionType(
                                color: currentSelected.id == depart.id
                                    ? color3
                                    : Colors.black54,
                                textt: depart.name,
                                fontWeight: currentSelected.id == depart.id
                                    ? FontWeight.bold
                                    : null,
                                ontap: () async {
                                  ref
                                          .read(
                                            selectedDepartmentProvider.notifier,
                                          )
                                          .state =
                                      depart;

                                  await ref
                                      .read(sectionfun.notifier)
                                      .fetchclincs(id: depart.id);
                                },
                              );
                            },
                          ),
                        ),
                        const SizedBox(height: 10),
                        SizedBox(
                          height: clinicsListHeight,
                          child: clincsData.department.isEmpty
                              ? const Center(child: Text("No clinics data"))
                              : ListView.builder(
                                  padding: EdgeInsets.zero,
                                  itemCount: clincsData.department.length,
                                  itemBuilder: (context, index) {
                                    final clinic = clincsData.department[index];
                                    return Padding(
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 8,
                                      ),
                                      child: Clilncscard(
                                        id: clinic.id.toString(),
                                        name: clinic.name,
                                        icon1: Icons.delete,
                                        onpress: () async {
                                          final selectedDep = ref.read(
                                            selectedDepartmentProvider,
                                          );
                                          if (selectedDep == null) return;

                                          await ref
                                              .read(sectionfun.notifier)
                                              .deleteclincs(
                                                clinic_id: clinic.id,
                                              );

                                          await ref
                                              .read(sectionfun.notifier)
                                              .fetchclincs(id: selectedDep.id);
                                        },
                                      ),
                                    );
                                  },
                                ),
                        ),
                      ],
                    ),
            ),
          ),
        ],
      ),
    );
  }
}
