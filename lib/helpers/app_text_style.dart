import 'package:flutter/material.dart';
import 'helper.dart';

class AppTextStyle {
  static const String _fontFamily = 'Inter';

  static TextStyle interFont(double fontSize,
      {Color color = Colors.black, FontWeight fontWeight = FontWeight.normal}) {
    return TextStyle(
      fontFamily: _fontFamily,
      color: color,
      fontSize: fontSize,
      fontWeight: fontWeight,
    );
  }

  static TextStyle get title => TextStyle(
        fontFamily: _fontFamily,
        color: Colors.white,
        fontSize: AppValues.f22,
        fontWeight: FontWeight.bold,
        height: 1.2,
      );

  static TextStyle get description => TextStyle(
        fontFamily: _fontFamily,
        color: Colors.white,
        fontSize: AppValues.f16,
        fontWeight: FontWeight.normal,
        height: 1.5,
      );

  static TextStyle get button => TextStyle(
        fontFamily: _fontFamily,
        color: AppColors.text,
        fontSize: AppValues.f16,
        fontWeight: FontWeight.w600,
      );

  // Add more styles as needed
}
