import 'dart:io';
import 'package:admin_doctor_project2/helper/api.dart';
import 'package:admin_doctor_project2/helper/constants.dart';
import 'package:admin_doctor_project2/page/account_mangement.dart';
import 'package:admin_doctor_project2/widget/appbar_wedgiet.dart';
import 'package:admin_doctor_project2/widget/backgroundpage.dart';
import 'package:admin_doctor_project2/widget/usercard.dart';
import 'package:admin_doctor_project2/widget/usertype.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import '../model/showuser.dart';
import '../provider/alluser_provider.dart';

final selectedRoleProvider = StateProvider<String>((ref) => "admin");

final usersFutureProvider = FutureProvider.autoDispose<showalluser?>((
  ref,
) async {
  final role = ref.watch(selectedRoleProvider);
  final allUser = ref.read(alluserprovider);
  return await allUser.showuser(role: role);
});

class Alluser extends ConsumerWidget {
  Alluser({super.key});
  final api_helper api = api_helper();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedRole = ref.watch(selectedRoleProvider);
    final usersAsync = ref.watch(usersFutureProvider);

    return Scaffold(
      body: Stack(
        children: [
          const Backgroundpage(),
          Positioned(
            top: 70,
            left: 20,
            child: AppbarWedgiet(
              textt: "All User",
              back: false,
              iconapp: Icons.person,
              onpress: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => AccountManagement()),
                );
              },
              iconsuff: Icons.person_add_alt_1_sharp,
              sufficonshow: true,
            ),
          ),
          Positioned(
            top: 140,
            left: 35,
            right: 30,
            bottom: 90,
            child: Column(
              children: [
                Usertype(
                  textt: ["admin", "secretary", "doctor", "patient"],
                  selecttextt: selectedRole,
                  onSelect: (role) {
                    ref.read(selectedRoleProvider.notifier).state = role;
                  },
                ),
                Expanded(
                  child: usersAsync.when(
                    data: (users) {
                      if (users == null || users.data.isEmpty) {
                        return const Center(child: Text("No users found."));
                      }
                      return ListView.builder(
                        padding: EdgeInsets.all(0),
                        itemCount: users.data.length,
                        itemBuilder: (context, index) {
                          final user = users.data[index];
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            child: Usercard(
                              isdctor: selectedRole == "doctor",
                              doing: user.specialization ?? "",
                              email: user.email ?? "",
                              id: user.id.toString(),
                              name: user.name ?? "",
                              icon2: Material(
                                color: Colors.transparent,
                                child: InkWell(
                                  borderRadius: BorderRadius.circular(20.0),
                                  onTap: () async {
                                    final picker = ImagePicker();
                                    final picked = await picker.pickImage(
                                      source: ImageSource.gallery,
                                    );

                                    if (picked != null) {
                                      File imageFile = File(picked.path);

                                      bool success = await api.uploadImage(
                                        url: "doctors/${user.id}/image",
                                        file: imageFile,
                                        fieldName: "image",
                                      );

                                      if (success) {
                                        ScaffoldMessenger.of(
                                          context,
                                        ).showSnackBar(
                                          const SnackBar(
                                            content: Text(
                                              "Image uploaded successfully",
                                            ),
                                          ),
                                        );
                                      } else {
                                        ScaffoldMessenger.of(
                                          context,
                                        ).showSnackBar(
                                          const SnackBar(
                                            content: Text(
                                              "Failed to upload image",
                                            ),
                                          ),
                                        );
                                      }
                                    }
                                  },
                                  child: const Padding(
                                    padding: EdgeInsets.only(right: 8.0),
                                    child: Icon(
                                      Icons.add_a_photo,
                                      color: color2,
                                      size: 20,
                                    ),
                                  ),
                                ),
                              ),
                              listicon: false,
                              icon1: Icons.delete,
                              onpress: () async {
                                final Userr = ref.watch(alluserprovider);
                                final response = await Userr.deleteuser(
                                  user_id: user.userid,
                                  role: selectedRole,
                                );
                                if (response.status == 1) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        extractMessage(response.message),
                                      ),
                                    ),
                                  );
                                  ref.invalidate(usersFutureProvider);
                                }
                              },
                            ),
                          );
                        },
                      );
                    },
                    loading: () =>
                        const Center(child: CircularProgressIndicator()),
                    error: (e, _) => Center(child: Text("Error: $e")),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
