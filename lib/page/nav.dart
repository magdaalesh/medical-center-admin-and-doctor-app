import 'package:admin_doctor_project2/page/alluser.dart';
import 'package:admin_doctor_project2/page/clincs.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../provider/homepageprovider.dart';
import '/helper/constants.dart';
import 'homepage.dart';
import 'login.dart';

final navIndexProvider = StateProvider<int>((ref) => 0);

class nav extends ConsumerWidget {
  nav({super.key});
  final List<Widget> pages = [Alluser(), Clincs()];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final index = ref.watch(navIndexProvider);

    return Scaffold(
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 20),
        child: FloatingActionButton(
          backgroundColor: color1,
          mini: true,
          child: const Icon(Icons.logout, color: Colors.white),
          onPressed: () {
            ref.watch(homepagefun).logout();
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => Login()),
            );
          },
        ),
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: IndexedStack(index: index, children: pages),
          ),

          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(25),
              child: Container(
                decoration: BoxDecoration(color: Colors.transparent),
                child: NavigationBarTheme(
                  data: NavigationBarThemeData(
                    indicatorColor: Colors.transparent,
                    labelTextStyle:
                        MaterialStateProperty.resolveWith<TextStyle>((states) {
                          if (states.contains(MaterialState.selected)) {
                            return const TextStyle(
                              color: color3,
                              fontWeight: FontWeight.bold,
                            );
                          }
                          return const TextStyle(color: Colors.grey);
                        }),
                    iconTheme: MaterialStateProperty.resolveWith<IconThemeData>(
                      (states) {
                        if (states.contains(MaterialState.selected)) {
                          return const IconThemeData(color: color3, size: 30);
                        }
                        return const IconThemeData(
                          color: Colors.grey,
                          size: 25,
                        );
                      },
                    ),
                  ),
                  child: NavigationBar(
                    selectedIndex: index,
                    backgroundColor: Colors.transparent,
                    onDestinationSelected: (value) {
                      ref.read(navIndexProvider.notifier).state = value;
                    },
                    destinations: const [
                      NavigationDestination(
                        icon: Icon(Icons.person),
                        label: 'Accounts',
                      ),
                      NavigationDestination(
                        icon: Icon(Icons.medical_services_rounded),
                        label: 'sections',
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
