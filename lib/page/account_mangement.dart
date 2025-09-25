import 'package:admin_doctor_project2/helper/constants.dart';
import 'package:admin_doctor_project2/provider/mangement_account.dart';
import 'package:admin_doctor_project2/widget/appbar_wedgiet.dart';
import 'package:admin_doctor_project2/widget/backgroundpage.dart';
import 'package:admin_doctor_project2/widget/usercard.dart';
import 'package:admin_doctor_project2/widget/usertype.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final selectedRoleProvider = StateProvider<String>((ref) => "admin");

class AccountManagement extends ConsumerWidget {
  const AccountManagement({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedRole = ref.watch(selectedRoleProvider);
    final usersProvider = ref.watch(mangementaccount);

    ref.listen<String>(selectedRoleProvider, (previous, next) {
      if (previous != next) {
        ref.read(mangementaccount.notifier).fetchUsers(role: next);
      }
    });

  
    return Scaffold(
      body: Stack(
        children: [
          Backgroundpage(),
          Positioned(
            top: 70,
            child: AppbarWedgiet(textt: "Account Management"),
          ),
          Positioned(
            top: 140,
            left: 50,
            right: 20,
            bottom: 10,
            child: SizedBox(
              width: MediaQuery.of(context).size.width,
              child: Column(
                children: [
                  Usertype(
                    textt: ["admin", "secretary", "doctor"],
                    selecttextt: selectedRole,
                    onSelect: (role) {
                      ref.read(selectedRoleProvider.notifier).state = role;
                    },
                  ),
                  const SizedBox(height: 10),
                  Expanded(
                    child: usersProvider.isLoading
                        ? const Center(child: CircularProgressIndicator())
                        : (usersProvider.data.isEmpty
                              ? const Center(child: Text("no panding regester"))
                              : ListView.builder(
                                  padding: EdgeInsets.zero,
                                  itemCount: usersProvider.data.length,
                                  itemBuilder: (context, index) {
                                    final user = usersProvider.data[index];
                                    return Padding(
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 8,
                                      ),
                                      child: Usercard(
                                        email: user.email,
                                        id: user.id.toString(),
                                        isdctor: user.role == "doctor",
                                        name: user.name,
                                        listicon: true,
                                        doing: user.email,
                                        icon1: Icons.done,
                                        onpress: () async {
                                          final response = await usersProvider
                                              .aprove(id: user.id);
                                          if (response.status == 1) {
                                            ScaffoldMessenger.of(
                                              context,
                                            ).showSnackBar(
                                              SnackBar(
                                                content: Text(
                                                  extractMessage(
                                                    response.message,
                                                  ),
                                                ),
                                              ),
                                            );
                                          }
                                          ref
                                              .read(mangementaccount.notifier)
                                              .fetchUsers(role: selectedRole);
                                        },
                                        icon2: Material(
                                          color: Colors.transparent,
                                          child: InkWell(
                                            borderRadius: BorderRadius.circular(
                                              20.0,
                                            ),
                                            onTap: () async {
                                              final response =
                                                  await usersProvider.reject(
                                                    id: user.id,
                                                  );
                                              if (response.status == 1) {
                                                ScaffoldMessenger.of(
                                                  context,
                                                ).showSnackBar(
                                                  SnackBar(
                                                    content: Text(
                                                      extractMessage(
                                                        response.message,
                                                      ),
                                                    ),
                                                  ),
                                                );
                                              }
                                              ref
                                                  .read(
                                                    mangementaccount.notifier,
                                                  )
                                                  .fetchUsers(
                                                    role: selectedRole,
                                                  );
                                            },
                                            child: Padding(
                                              padding: const EdgeInsets.only(
                                                right: 8.0,
                                              ),
                                              child: Icon(
                                                Icons.close,
                                                color: Colors.redAccent[200],
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                )),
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
