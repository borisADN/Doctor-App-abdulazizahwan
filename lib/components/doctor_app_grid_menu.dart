import 'package:application/models/doctor.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg_provider/flutter_svg_provider.dart';

class DoctorAppGridMenu extends StatelessWidget {
  const DoctorAppGridMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true, // Important to prevent unbounded height error
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        mainAxisSpacing: 8,
      ),
      padding: EdgeInsets.all(0),
      itemCount: doctorMenu.length,
      itemBuilder: (context, index) {
        return GestureDetector(
          onTap: () {
            switch (index) {
              case 0:
                // Navigate to Consultation screen
                break;
              case 1:
                // Navigate to Dental screen
                break;
              case 2:
                // Navigate to Heart screen
                break;
              case 3:
                // Navigate to Hospitals screen
                break;
              case 4:
                // Navigate to Medicines screen
                break;
              case 5:
                // Navigate to Physician screen
                break;
              case 6:
                // Navigate to Skin screen
                break;
              case 7:
                // Navigate to Surgeon screen
                break;
              default:
              // Handle default case if needed
            }
          },
          child: Container(
            constraints: const BoxConstraints(
              maxHeight: 81,
            ), // Set a maximum height for the grid items
            child: Column(
              children: [
                Container(
                  constraints: const BoxConstraints(
                    minHeight: 56,
                    minWidth: 56,
                    maxHeight: 69,
                    maxWidth: 69,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    image: DecorationImage(
                      fit: BoxFit.cover,
                      image: Svg(doctorMenu[index].image),
                    ),
                  ),
                ),

                const SizedBox(height: 4),

                Expanded(
                  child: Text(
                    doctorMenu[index].name,
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      fontSize: 14,
                      // color: kGreyColor900,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
