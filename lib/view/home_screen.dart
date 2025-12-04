import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:music_app/util/constant.dart';
import 'package:music_app/view/display_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  final List<Map<String, String>> posterList = const [
    {'image': 'assets/poster1.jpg', 'name': ' Dead Inside', 'year': ' 2020'},
    {'image': 'assets/poster2.png', 'name': ' Alone', 'year': ' 2023'},
    {'image': 'assets/poster3.jpg', 'name': ' Heartless', 'year': ' 2023'},
  ];

  final List<Map<String, String>> singersList = const [
    {
      'image': 'assets/singer1.jpg',
      'name': 'We Are Chaos',
      'year': '2023 * Easy Living',
    },
    {
      'image': 'assets/singer2.jpg',
      'name': 'Smile',
      'year': '2023 * Berrechid',
    },
  ];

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
                'assets/home_bg.png',
                fit: BoxFit.cover,
                height: height * 0.45,
              ),
              Positioned(
                bottom: -150,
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
                left: width * 0.05,
                top: height * 0.3,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'A.L.O.N.E',
                      style: GoogleFonts.inter(
                        fontSize: width * 0.08,
                        height: 1.18,
                        color: white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: red,
                        borderRadius: BorderRadius.circular(40),
                      ),
                      child: Text(
                        'Subscribe',
                        style: GoogleFonts.inter(
                          fontSize: width * 0.04,
                          fontWeight: FontWeight.w600,
                          color: blackShade,
                          height: 1,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          DotsIndicator(
            dotsCount: 3,
            position: 0,
            decorator: DotsDecorator(
              activeColor: redBorder,
              color: greyShade1,
              spacing: EdgeInsets.symmetric(horizontal: 3, vertical: 10),
              size: const Size.square(7.0),
              activeSize: const Size(21.0, 7.0),
              activeShape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10.0),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Column(
              children: [
                Row(
                  children: [
                    Text(
                      'Discography',
                      style: GoogleFonts.inter(
                        color: red,
                        fontSize: width * 0.045,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0,
                        height: 1,
                      ),
                    ),
                    Spacer(),
                    Text(
                      "See all",
                      style: GoogleFonts.inter(
                        color: darkYellow,
                        fontSize: width * 0.04,
                        fontWeight: FontWeight.w400,
                        letterSpacing: 0,
                        height: 1,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                SizedBox(
                  height: 175,
                  child: GestureDetector(
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => DisplayScreen(),
                        ),
                      );
                    },
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: posterList.length,
                      itemBuilder: (_, index) {
                        return posterCard(index, width);
                      },
                      separatorBuilder: (_, _) {
                        return const SizedBox(width: 15);
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 15),
                Row(
                  children: [
                    Text(
                      'Popular Singers',
                      style: GoogleFonts.inter(
                        color: greyShade,
                        fontSize: width * 0.04,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0,
                        height: 1,
                      ),
                    ),
                    Spacer(),
                    Text(
                      "See all",
                      style: GoogleFonts.inter(
                        color: darkYellow,
                        fontSize: width * 0.04,
                        fontWeight: FontWeight.w400,
                        letterSpacing: 0,
                        height: 1,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                SizedBox(
                  height: 154,
                  child: ListView.separated(
                    padding: EdgeInsets.zero,
                    itemCount: singersList.length,
                    itemBuilder: (_, index) {
                      return singersCard(width, index);
                    },
                    separatorBuilder: (_, _) {
                      return const SizedBox(height: 0);
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget singersCard(double width, int index) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Image.asset(singersList[index]['image']!),
      ),
      title: Text(
        singersList[index]['name']!,
        style: GoogleFonts.inter(
          fontSize: width * 0.035,
          color: greyShade,
          fontWeight: FontWeight.w400,
          letterSpacing: 0,
          height: 1,
        ),
      ),
      subtitle: Text(
        singersList[index]['year']!,
        style: GoogleFonts.inter(
          fontSize: width * 0.035,
          color: greyShade2,
          fontWeight: FontWeight.w400,
          letterSpacing: 0,
          height: 1,
        ),
      ),
      trailing: Icon(Icons.more_vert, color: greyShade3),
    );
  }

  Widget posterCard(int index, double width) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image.asset(
            posterList[index]['image']!,
            width: 120,
            height: 140,
            fit: BoxFit.cover,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          posterList[index]['name']!,
          style: GoogleFonts.inter(
            color: greyShade,
            fontSize: width * 0.035,
            fontWeight: FontWeight.w600,
            letterSpacing: 0,
            height: 1,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          posterList[index]['year']!,
          style: GoogleFonts.inter(
            color: greyShade2,
            fontSize: width * 0.03,
            fontWeight: FontWeight.w400,
            letterSpacing: 0,
            height: 1,
          ),
        ),
      ],
    );
  }
}
