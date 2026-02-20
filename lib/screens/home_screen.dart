import 'package:application/components/doctor_app_grid_menu.dart';
import 'package:application/components/home_screen_navbar.dart';
import 'package:application/components/top_doctors_list.dart';
import 'package:application/constants.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                HomeScreenNavbar(),
                
                const SizedBox(height: 30),

                RichText(
                  text: TextSpan(
                    style: Theme.of(context).textTheme.displayLarge,
                    children: <TextSpan>[
                      const TextSpan(text: 'Trouvez '),
                      TextSpan(
                        text: 'votre médecin!',
                        style: Theme.of(context).textTheme.displayLarge!
                            .copyWith(color: kGreyColor900),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                Container(
                  height: 56,
                  padding: const EdgeInsets.only(
                    right: 8,
                    left: 16,
                    bottom: 5,
                    top: 6,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: kGreyColor500,
                  ),
                  child: TextField(
                    style: Theme.of(
                      context,
                    ).textTheme.bodyMedium!.copyWith(color: kBlackColor900),
                    cursorHeight: 24,
                    decoration: InputDecoration(
                      suffixIcon: const Icon(
                        Icons.search,
                        color: kBlackColor900,
                      ),
                      suffixIconConstraints: const BoxConstraints(
                        maxHeight: 24,
                      ),
                      hintText: 'Rechercher ...',
                      hintStyle: Theme.of(context).textTheme.bodyMedium!
                          .copyWith(fontSize: 12, color: kGreyColor800),
                      contentPadding: const EdgeInsets.only(bottom: 5),
                      border: InputBorder.none,
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                DoctorAppGridMenu(),

                const SizedBox(height: 24),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Meilleurs médecins',
                      style: Theme.of(context).textTheme.displayMedium,
                    ),
                    Text(
                      'Voir tout',
                      style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                        fontSize: 14,
                        color: kBlueColor,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                TopDoctorsList(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
