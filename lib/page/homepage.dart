import 'package:admin_doctor_project2/page/login.dart';
import 'package:admin_doctor_project2/page/showallpatient.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:admin_doctor_project2/provider/homepageprovider.dart';
import '../widget/backgroundpage.dart';
import '../widget/appbar_wedgiet.dart';
import '../helper/constants.dart';
import 'medical_record.dart';

class Homepage extends ConsumerStatefulWidget {
  const Homepage({super.key});

  @override
  ConsumerState<Homepage> createState() => _HomepageState();
}

class _HomepageState extends ConsumerState<Homepage> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      ref.read(homepagefun).patientcountperday();
      ref.read(homepagefun).getDoctorAppointments();
    });
  }

  var medicalrecordnumber;
  @override
  Widget build(BuildContext context) {
    final provider = ref.watch(homepagefun);

    return Scaffold(
      floatingActionButton: FloatingActionButton(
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

      body: RefreshIndicator(
        onRefresh: () async {
          ref.read(homepagefun).patientcountperday();
          ref.read(homepagefun).getDoctorAppointments();
        },
        child: SingleChildScrollView(
          child: Stack(
            children: [
              Backgroundpage(),

              Positioned(
                top: 80,

                child: AppbarWedgiet(
                  textt: "Home page",
                  back: false,
                  iconapp: Icons.home,
                  sufficonshow: true,
                  iconsuff: Icons.person_4,
                  onpress: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return Showallpatient();
                        },
                      ),
                    );
                  },
                ),
              ),

              // Positioned(
              //   top: 140,
              //   left: 40,
              //   child:

              // ),
              Positioned(
                top: 240,
                right: 2,
                left: 20,
                child: SizedBox(
                  height: 380,
                  child: ListView.builder(
                    padding: EdgeInsets.zero,
                    itemCount: provider.data.length,
                    itemBuilder: (context, index) {
                      final dayAppointments = provider.data[index];
                      return Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 8,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              " ${dayAppointments.date} ${dayAppointments.day}",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: color1,
                              ),
                            ),
                            const SizedBox(height: 16),
                            SizedBox(
                              height: 90,
                              width: double.infinity,
                              child: GridView.builder(
                                scrollDirection: Axis.horizontal,
                                gridDelegate:
                                    const SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: 2,
                                      mainAxisExtent: 90,
                                      crossAxisSpacing: 5,
                                      mainAxisSpacing: 5,
                                    ),
                                itemCount: dayAppointments.appointments.length,
                                itemBuilder: (context, index) {
                                  final time =
                                      dayAppointments.appointments[index];
                                  return Container(
                                    decoration: BoxDecoration(
                                      borderRadius: const BorderRadius.all(
                                        Radius.circular(20),
                                      ),
                                      border: Border.all(color: color1),
                                    ),
                                    child: Center(
                                      child: Text(
                                        "${time.time}",
                                        style: TextStyle(fontSize: 13),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ),

              Positioned(
                bottom: 70,
                left: 20,
                child: Row(
                  children: [
                    const Text(
                      "patient per day : ",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    if (provider.isLoading)
                      const CircularProgressIndicator(strokeWidth: 2)
                    else if (provider.errorMessage.isNotEmpty)
                      Text(
                        provider.errorMessage,
                        style: const TextStyle(color: Colors.red),
                      )
                    else
                      Text(
                        "${provider.patientCount}",
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: color1,
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
