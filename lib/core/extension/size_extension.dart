import 'package:flutter/material.dart';

class SizeConfig {
  static MediaQueryData? _mediaQueryData;
  static double? screenWidth;
  static double? screenHeight;
  static double? defaultSize;
  static Orientation? orientation;

  void init(BuildContext context) {
    _mediaQueryData = MediaQuery.of(context);
    screenWidth = _mediaQueryData!.size.width;
    screenHeight = _mediaQueryData!.size.height;
    orientation = _mediaQueryData!.orientation;
  }
}

extension SizeExtension on num {
  /// height extension
  double get h => (this / 812.0) * (SizeConfig.screenHeight ?? 0);

  /// width extension
  double get w => (this / 375.0) * (SizeConfig.screenWidth ?? 0);

  /// vertical space
  Widget get verticalSpace => SizedBox(height: h);

  /// horizontal space
  Widget get horizontalSpace => SizedBox(width: w);
}