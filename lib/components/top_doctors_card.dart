import 'package:application/constants.dart';
import 'package:application/models/doctor.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

class TopDoctorsCard extends StatelessWidget {
  const TopDoctorsCard({super.key, required this.doctor});

  final Doctor? doctor;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 16),
      child: Container(
        color: Colors.transparent,
        height: 80,
        width: MediaQuery.of(context).size.width - 32,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment
              .stretch, // Permet à la Row de prendre toute la hauteur du Container
          children: [
            Container(
              width: 88,
              height: 80,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                image: DecorationImage(
                  image: AssetImage(doctor!.doctorPicture),
                  fit: BoxFit.cover,
                ),
              ),
            ),

            SizedBox(width: 16),

            Flexible(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start, // Aligne le texte à gauche
                children: [
                  Text(
                    doctor!.doctorName,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                    style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                      color: Colors.black,
                      fontWeight: FontWeight.w500,
                    ),
                  ),

                  SizedBox(height: 4),

                  Text(
                    '${doctor!.doctorSpecialty} - ${doctor!.doctorHospital}',
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                    style: Theme.of(
                      context,
                    ).textTheme.bodyMedium!.copyWith(color: Colors.grey[600]),
                  ),

                  Spacer(),

                  SizedBox(
                    width: MediaQuery.of(context).size.width - 136,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            RatingBar.builder(
                              itemSize: 16,
                              initialRating: double.parse(doctor!.doctorRating),
                              minRating: 1,
                              direction: Axis.horizontal,
                              itemCount: 5,
                              itemPadding: EdgeInsets.all(0),
                              unratedColor: kGreyColor600,
                              itemBuilder: (context, _) =>
                                  Icon(Icons.star, color: kYellowColor),
                              onRatingUpdate: (rating) {
                                debugPrint(rating.toString());
                              },
                            ),
                            SizedBox(width: 4),
                            Text(
                              doctor!.doctorNumberOfPatient,
                              style: Theme.of(context).textTheme.bodyMedium!
                                  .copyWith(
                                    color: Colors.grey[600],
                                    fontSize: 12,
                                  ),
                            ),
                          ],
                        ),

                        Container(
                          height: 24,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 13,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(4),
                            color: doctor!.doctorIsOpen
                                ? kGreenLightColor
                                : kRedLightColor,
                          ),
                          child: Text(
                            doctor!.doctorIsOpen ? 'ouvert' : 'fermé',
                            style: Theme.of(context).textTheme.bodyMedium!
                                .copyWith(
                                  color: doctor!.doctorIsOpen
                                      ? kGreenColor
                                      : kRedColor,
                                ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
