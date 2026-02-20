import 'package:application/components/top_doctors_card.dart';
import 'package:application/models/doctor.dart';
import 'package:flutter/material.dart';

class TopDoctorsList extends StatelessWidget {
  const TopDoctorsList({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap:
          true, // Permet à la ListView de prendre seulement l'espace nécessaire
      physics:
          NeverScrollableScrollPhysics(), // Désactive le défilement de la ListView
      itemCount: topDoctors.length,
      itemBuilder: (context, index) {
        final doctor = topDoctors[index];
        return GestureDetector(
          onTap: () {
            // Navigate to doctor detail screen
            Navigator.pushNamed(context, '/doctorDetail', arguments: doctor);
          },
          child: TopDoctorsCard(doctor: doctor),
        );
      },
    );
  }
}
