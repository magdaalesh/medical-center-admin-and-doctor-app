import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../helper/constants.dart';
import '../provider/shose_Clincsprovider.dart';

class ShooseclincsWedgwt extends ConsumerWidget {
  final String name;
  final int id; 
  ShooseclincsWedgwt({super.key, required this.name, required this.id});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedClinicId = ref.watch(selectedClinicProvider);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: color1),
        ),
        child: RadioListTile<int>(
          title: Text(name),
          value: id,                 
          groupValue: selectedClinicId, 
          activeColor: color2,
          onChanged: (value) {
            ref.read(selectedClinicProvider.notifier).state = value!;
          },
        ),
      ),
    );
  }
}
