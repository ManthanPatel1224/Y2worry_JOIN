import 'package:flutter/cupertino.dart';

class AppSize {
  static late double screenWidth;
  static late double screenHeight;

  static void init(BuildContext context) {
    final media = MediaQuery.of(context);
    screenWidth = media.size.width;
    screenHeight = media.size.height;
  }

  // Width
  static double w(double value) => screenWidth * (value / 375);

  // Height
  static double h(double value) => screenHeight * (value / 812);

  // Font
  static double sp(double value) => screenWidth * (value / 375);
}