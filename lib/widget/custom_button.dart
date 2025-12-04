import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:music_app/util/constant.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final Color fillColor;
  final Color textColor;
  final Color borderColor;
  final double width;
  const CustomButton({
    super.key,
    required this.text,
    this.fillColor = red,
    this.textColor = red,
    this.borderColor = redBorder,
    this.width = 252,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: 50,
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 7),
      decoration: BoxDecoration(
        color: fillColor,
        borderRadius: BorderRadius.circular(19),
        border: Border.all(color: borderColor, width: 1),
      ),
      child: Center(
        child: Text(
          text,
          style: GoogleFonts.inter(
            fontWeight: FontWeight.w600,
            fontSize: width * 0.05,
            height: 1,
            letterSpacing: 0,
            color: textColor,
          ),
        ),
      ),
    );
  }
}
