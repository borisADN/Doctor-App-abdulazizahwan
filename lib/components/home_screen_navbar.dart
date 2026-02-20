import 'package:flutter/material.dart';
import 'package:flutter_svg_provider/flutter_svg_provider.dart';

class HomeScreenNavbar extends StatelessWidget {
  const HomeScreenNavbar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          height: 24,
          width: 24,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: Svg('assets/svg/icon-burger.svg', size: Size(24, 24)),
            ),
          ),
        ),

        SizedBox(
          height: 36,
          width: 36,
          child: CircleAvatar(
            backgroundImage: AssetImage('assets/images/my_profile.jpeg'),
          ),
        ),
        
      ],
    );
  }
}
