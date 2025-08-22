import 'package:flutter/material.dart';

class AppStyle {
  // screen width
  static double screenWidth(BuildContext context) =>
      MediaQuery.of(context).size.width;

  // screen height
  static double screenHeight(BuildContext context) =>
      MediaQuery.of(context).size.height;

  // screen orientation
  static Orientation screenOrientation(BuildContext context) =>
      MediaQuery.of(context).orientation;

  // detect if mobile device (width < 600)
  static bool isMobile(BuildContext context) =>
      screenWidth(context) < 600;

  // detect if desktop device (width >= 600)
  static bool isDesktop(BuildContext context) =>
      screenWidth(context) >= 600;

  // return color based on device
  static Color deviceColor(BuildContext context) {
    if (isMobile(context)) {
      return Colors.blue; // mobile color
    } else {
      return Colors.green; // desktop color
    }
  }
}
