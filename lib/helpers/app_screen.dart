import 'dart:io';

import 'package:sizer/sizer.dart';

class Screen {
  static double width = Device.width;
  static double height = Device.height;
  static double scale = Device.width / 393;
  static double heightScale = Device.height / 1194;

  static bool get isIphone {
    return Platform.isIOS;
  }

  static bool get isAndroid {
    return Platform.isAndroid;
  }
}

extension ScreenScale on num {
  /// Calculates the height depending on the device's screen size
  double get ss => this * Screen.scale;
  double get sh => this * Screen.heightScale;
}
