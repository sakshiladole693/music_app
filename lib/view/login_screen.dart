import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:music_app/util/constant.dart';
import 'package:music_app/view/home_screen.dart';
import 'package:music_app/widget/custom_button.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: blackShade,
      body: Column(
        children: [
          Stack(
            children: [
              Image.asset(
                'assets/bg.png',
                fit: BoxFit.cover,
                height: height * 0.75,
              ),
              Positioned(
                bottom: -70,
                left: 0,
                right: 0,
                child: Image.asset(
                  'assets/ellipse.png',
                  fit: BoxFit.cover,
                  width: 200,
                  height: 200,
                ),
              ),
              Positioned(
                left: width * 0.1,
                top: height * 0.5,
                child: Text(
                  'Dancing between\nThe shadows\nOf rhythm',
                  style: GoogleFonts.inter(
                    fontSize: width * 0.08,
                    height: 1.18,
                    color: white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Positioned(
                left: width * 0.15,
                top: height * 0.67,
                child: CustomButton(
                  text: 'Get Started',
                  textColor: blackShade,
                  width: width * 0.7,
                ),
              ),
            ],
          ),
          const SizedBox(height: 2),
          GestureDetector(
            onTap: () {
              Navigator.of(context).pushReplacement(
                MaterialPageRoute(builder: (context) => HomeScreen()),
              );
            },
            child: CustomButton(
              text: 'Continue with Email',
              borderColor: red,
              fillColor: Colors.transparent,
              width: width * 0.7,
            ),
          ),
          SizedBox(height: height * 0.025),
          Text(
            'by continuing you agree to terms \nof services and  Privacy policy',
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              fontSize: width * 0.035,
              height: 1.1,
              color: greyShade,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
