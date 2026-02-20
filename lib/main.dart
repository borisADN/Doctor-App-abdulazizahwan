import 'package:application/doctor_app_theme.dart';
import 'package:application/screens/doctor_detail_screen.dart';
import 'package:application/screens/home_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: DoctorAppTheme.lightTheme,
      initialRoute: '/',
      routes: {
        '/': (context) => HomeScreen(),
        '/doctorDetail': (context) => const DoctorDetailScreen(),
      },
      debugShowCheckedModeBanner: false,
    );
  }
}
