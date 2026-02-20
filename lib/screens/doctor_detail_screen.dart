import 'package:application/constants.dart';
import 'package:application/models/doctor.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg_provider/flutter_svg_provider.dart';

class DoctorDetailScreen extends StatelessWidget {
  const DoctorDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final doctor = ModalRoute.of(context)!.settings.arguments as Doctor;

    return Scaffold(
      body: Column(
        children: [
          Container(
            alignment: Alignment.topCenter,
            height: MediaQuery.of(context).size.height * 0.5,
            decoration: BoxDecoration(
              color: kGreyColor500,
              image: DecorationImage(
                image: AssetImage(doctor.doctorPicture),
                // fit: BoxFit.cover,
              ),
            ),
            child: SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 30),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Container(
                        height: 24,
                        width: 24,
                        decoration: const BoxDecoration(
                          image: DecorationImage(
                            image: Svg('assets/svg/icon-back.svg'),
                          ),
                        ),
                      ),
                    ),

                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Container(
                        height: 24,
                        width: 24,
                        decoration: const BoxDecoration(
                          image: DecorationImage(
                            image: Svg('assets/svg/icon-bookmark.svg'),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          Container(
            height: MediaQuery.of(context).size.height * 0.5,
            padding: EdgeInsets.all(16),
            child: Column(
              children: [
                SizedBox(height: 24),
                Text(
                  doctor.doctorName,
                  style: Theme.of(context).textTheme.headlineLarge,
                ),
                SizedBox(height: 8),

                Text(
                  '${doctor.doctorSpecialty} • ${doctor.doctorHospital} ',
                  style: Theme.of(
                    context,
                  ).textTheme.headlineSmall!.copyWith(color: kGreyColor800),
                ),

                SizedBox(height: 16),
                Text(
                  '${doctor.doctorName} • ${doctor.doctorDescription} ',
                  overflow: TextOverflow.ellipsis,
                  maxLines: 5,
                  style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                    color: kGreyColor700,
                    letterSpacing: 0.5,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                SizedBox(height: 16),
                Spacer(),
                IntrinsicHeight(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Column(
                        children: [
                          Text(
                            'Experience',
                            style: Theme.of(context).textTheme.headlineMedium!
                                .copyWith(
                                  color: kBlackColor900,
                                  fontWeight: FontWeight.w400,
                                ),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                doctor.doctorYearOfExperience.toString(),
                                style: Theme.of(context)
                                    .textTheme
                                    .headlineMedium!
                                    .copyWith(
                                      color: kBlueColor,
                                      fontWeight: FontWeight.w400,
                                    ),
                              ),
                              const SizedBox(width: 4),
                              Text(
                                'ans',
                                style: Theme.of(context)
                                    .textTheme
                                    .headlineMedium!
                                    .copyWith(
                                      color: kGreyColor800,
                                      fontWeight: FontWeight.w400,
                                    ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(width: 8),
                      const VerticalDivider(thickness: 1, color: kGreyColor400),
                      Column(
                        children: [
                          Text(
                            'Patients',
                            style: Theme.of(context).textTheme.headlineMedium!
                                .copyWith(
                                  color: kBlackColor900,
                                  fontWeight: FontWeight.w400,
                                ),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                doctor.doctorNumberOfPatient.toString(),
                                style: Theme.of(context)
                                    .textTheme
                                    .headlineMedium!
                                    .copyWith(
                                      color: kBlueColor,
                                      fontWeight: FontWeight.w400,
                                    ),
                              ),
                              const SizedBox(width: 4),
                              Text(
                                'pts',
                                style: Theme.of(context)
                                    .textTheme
                                    .headlineMedium!
                                    .copyWith(
                                      color: kGreyColor800,
                                      fontWeight: FontWeight.w400,
                                    ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(width: 8),
                      const VerticalDivider(thickness: 1, color: kGreyColor400),
                      Column(
                        children: [
                          Text(
                            'Evaluation',
                            style: Theme.of(context).textTheme.headlineMedium!
                                .copyWith(
                                  color: kBlackColor900,
                                  fontWeight: FontWeight.w400,
                                ),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                doctor.doctorRating.toString(),
                                style: Theme.of(context)
                                    .textTheme
                                    .headlineMedium!
                                    .copyWith(
                                      color: kBlueColor,
                                      fontWeight: FontWeight.w400,
                                    ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const Spacer(),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    
                    Container(
                      height: 56,
                      width: 56,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        color: kBlueColor,
                        image: const DecorationImage(
                          image: Svg(
                            'assets/svg/icon-chat.svg',
                            size: Size(36, 36),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(width: 16),

                    Container(
                      height: 56,
                      width: MediaQuery.of(context).size.width - 104,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        color: kGreenColor,
                      ),
                      child: Center(
                        child: Text(
                          'Prendre rendez-vous',
                          style: Theme.of(context).textTheme.headlineMedium!
                              .copyWith(
                                color: kWhiteColor,
                                fontWeight: FontWeight.w700,
                              ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
