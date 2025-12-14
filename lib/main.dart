import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/landing_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'UIN Inventory',
      theme: ThemeData(
        primaryColor: Color(0xFF800000),
        textTheme:
            GoogleFonts.poppinsTextTheme(), // Menggunakan Font Poppins agar modern
      ),
      home: LandingScreen(),
    );
  }
}
