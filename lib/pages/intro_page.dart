import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sushi_restaurant/button/my_button.dart';
import 'package:sushi_restaurant/color/colors.dart';

class IntroPage extends StatefulWidget {
  const IntroPage({super.key});

  @override
  State<IntroPage> createState() => _IntroPageState();
}

class _IntroPageState extends State<IntroPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: color4,
      body: Padding(
        padding: const EdgeInsets.all(30.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'DOSA DELIGHT',
              style: GoogleFonts.dmSerifDisplay(fontSize: 28, color: color3),
            ).animate().slide(delay: 500.ms),
            const SizedBox(
              height: 25,
            ),
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: SizedBox(
                height: 300,
                width: 300,
                child: Image.asset('images/6854670.jpg'),
              ),
            ).animate().slide(delay: 500.ms),
            const SizedBox(
              height: 25,
            ),
            Text(
              'THE TASTE OF SOUTH INDIAN FOOD',
              style: GoogleFonts.dmSerifDisplay(fontSize: 44, color: color3),
            ).animate().slide(delay: 500.ms),
            //const SizedBox(height: 10,),
            Text(
              'Feel the taste of the most popular South Indian from anywhere and anytime',
              style: GoogleFonts.dmSerifDisplay(fontSize: 15, color: color3),
            ).animate().slide(delay: 500.ms),
            const SizedBox(
              height: 25,
            ),
            MyButton(
                text: 'Get Started',
                color: color3,
                onTap: () {
                  Navigator.pushNamed(context, '/menupage');
                }).animate().slide(delay: 500.ms),
          ],
        ),
      ),
    );
  }
}
