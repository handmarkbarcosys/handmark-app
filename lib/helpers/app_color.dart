import 'package:flutter/material.dart';

class AppColors {
  static final Color primaryThemeColor = hexToColor('#7D6139');
  static final Color secondaryColour = hexToColor('#FCF2D9');
  static final Color navigavtionColor = hexToColor('#FCF2D9');
  static final Color textPrimaryColor = hexToColor('#32332A');
  static final Color whiteColor = hexToColor('#FFFFFF');
  static final Color text = hexToColor('#393F42');
  static final Color hex696969 = hexToColor('#696969');
  static final Color hex2E2E2E = hexToColor('#2E2E2E');
  static final Color hex5C5C5C = hexToColor('#5C5C5C');
  static final Color hex718096 = hexToColor('#718096');
  static final Color hex2B1F1F = hexToColor('#2B1F1F');
  static final Color neutralGrey700 = hexToColor('#1F2937');
  static final Color neutralGrey400 = hexToColor('#9CA3AF');
  static final Color neutralGrey500 = hexToColor('#6B7280');
  static final Color neutralGrey200 = hexToColor('#E5E7EB');

  static final Color hex8F959E = hexToColor('#8F959E');
  static final Color black100 = hexToColor('#272727');
  static final Color hexBDBDBD = hexToColor('#BDBDBD');
  static final Color hexF7F7F7 = hexToColor('#F7F7F7');
  static final Color hexEDE0D4 = hexToColor('#EDE0D4');
  static final Color hex653B3B = hexToColor('#653B3B');
  static final Color hexF4F4F4 = hexToColor('#F4F4F4');
  static final Color hex4B5563 = hexToColor('#4B5563');
  static final Color hexEFF6FF = hexToColor('#EFF6FF');
  static final Color hexF59E0B = hexToColor('#F59E0B');
  static final Color hex1D1E20 = hexToColor('#1D1E20');
  static final Color hexF3F4F6 = hexToColor('#F3F4F6');
  static final Color hexEE4D2D = hexToColor('#EE4D2D'); //red

  static Color hexToColor(String hex) {
    hex = hex.replaceFirst('#', '');
    if (hex.length == 6) hex = 'FF$hex';
    return Color(int.parse(hex, radix: 16));
  }

  static const MaterialColor myColor = MaterialColor(
    _myPrimaryValue,
    <int, Color>{
      50: const Color(_myPrimaryValue),
      100: const Color(_myPrimaryValue),
      200: const Color(_myPrimaryValue),
      300: const Color(_myPrimaryValue),
      400: const Color(_myPrimaryValue),
      500: const Color(_myPrimaryValue),
      600: const Color(_myPrimaryValue),
      700: const Color(_myPrimaryValue),
      800: const Color(_myPrimaryValue),
      900: const Color(_myPrimaryValue),
    },
  );

  static const int _myPrimaryValue = 0xFF7D6139;
}
