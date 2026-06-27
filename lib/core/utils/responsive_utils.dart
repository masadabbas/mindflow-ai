import 'package:flutter/material.dart';

class ResponsiveUtils {
  ResponsiveUtils._();

  static bool isSmallScreen(BuildContext context) =>
      MediaQuery.of(context).size.width < 600;

  static bool isMediumScreen(BuildContext context) =>
      MediaQuery.of(context).size.width >= 600 &&
      MediaQuery.of(context).size.width < 900;

  static bool isLargeScreen(BuildContext context) =>
      MediaQuery.of(context).size.width >= 900;

  static double gridColumnWidth(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width > 900) return (width - 128 - 32) / 4;
    if (width > 600) return (width - 80 - 24) / 2;
    return width - 40;
  }

  static int gridColumnCount(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width > 900) return 4;
    if (width > 600) return 2;
    return 1;
  }
}
