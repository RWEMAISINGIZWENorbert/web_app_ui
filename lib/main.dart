
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'src/design/colors.dart';
import 'pages/home_page.dart';

void main() => runApp(NoToApp());

class NoToApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'No To - UI Clone',
      theme: ThemeData(
        textTheme: GoogleFonts.interTextTheme(),
        scaffoldBackgroundColor: AppColors.blackPurple,
      ),
      home: const HomePage(),
    );
  }
}
