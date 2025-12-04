import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:music_app/util/constant.dart';

class DisplayScreen extends StatelessWidget {
  const DisplayScreen({super.key});

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: blackShade,
      body: Column(
        children: [
          Image.asset(
            'assets/poster2.png',
            height: height * 0.7,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          Container(
            padding: EdgeInsets.symmetric(vertical: 10, horizontal: 15),
            height: height * 0.3,
            decoration: BoxDecoration(),
            child: Column(
              children: [
                Text(
                  'Alone in the Abyss',
                  style: GoogleFonts.inter(
                    fontSize: width * 0.07,
                    fontWeight: FontWeight.w400,
                    color: darkYellow,
                    height: 1,
                    letterSpacing: 0,
                  ),
                ),
                Text(
                  'Youlakou',
                  style: GoogleFonts.inter(
                    fontSize: width * 0.035,
                    fontWeight: FontWeight.w600,
                    color: white,
                  ),
                ),
                Align(
                  alignment: Alignment.topRight,
                  child: Image.asset('assets/icon.png'),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Text(
                      'Dynamic Warmup |',
                      style: GoogleFonts.secularOne(
                        fontSize: width * 0.035,
                        fontWeight: FontWeight.w400,
                        color: white,
                        height: 1,
                        letterSpacing: 0,
                      ),
                    ),
                    Spacer(),
                    Text(
                      '4 min',
                      style: GoogleFonts.inter(
                        fontSize: width * 0.035,
                        fontWeight: FontWeight.w400,
                        color: white,
                        height: 1,
                        letterSpacing: 0,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Container(
                  padding: EdgeInsets.only(right: 250),
                  height: 6,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: greyShade2,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Container(
                    height: 6,
                    width: width * 0.2,
                    decoration: BoxDecoration(
                      color: darkYellow,
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const SizedBox(width: 0),
                    Icon(Icons.loop, color: white),
                    Image.asset('assets/previous.png'),
                    Image.asset('assets/play.png'),
                    Transform.rotate(
                      angle: 135,
                      child: Image.asset('assets/previous.png'),
                    ),
                    Icon(Icons.volume_up, color: white),
                    const SizedBox(width: 0),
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
