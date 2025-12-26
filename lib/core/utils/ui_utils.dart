import 'package:flutter/material.dart';

class UiUtils {
  
  static const double designHeight = 844;
  static const double designWidth = 390;

  static double screenHeight(BuildContext context) =>
      MediaQuery.sizeOf(context).height;

  static double screenWidth(BuildContext context) =>
      MediaQuery.sizeOf(context).width;

  
  static double getResponsiveHeight(BuildContext context, double value) {
    return (value / designHeight) * screenHeight(context);
  }

  
  static double getResponsiveWidth(BuildContext context, double value) {
    return (value / designWidth) * screenWidth(context);
  }

  
  static double getResponsiveFontSize(BuildContext context, double fontSize) {
    double scaleFactor = screenWidth(context) / designWidth;
    return fontSize * scaleFactor;
  }
}


extension ResponsiveExtension on num {
  double h(BuildContext context) => UiUtils.getResponsiveHeight(context, toDouble());
  double w(BuildContext context) => UiUtils.getResponsiveWidth(context, toDouble());
  double sp(BuildContext context) => UiUtils.getResponsiveFontSize(context, toDouble());
}