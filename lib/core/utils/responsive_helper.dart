import 'package:flutter/material.dart';

class ResponsiveHelper {
  static bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.width < 768;

  static bool isTablet(BuildContext context) =>
      MediaQuery.of(context).size.width >= 768 &&
      MediaQuery.of(context).size.width < 1024;

  static bool isLaptop(BuildContext context) =>
      MediaQuery.of(context).size.width >= 1024 &&
      MediaQuery.of(context).size.width < 1440;

  static bool isDesktop(BuildContext context) =>
      MediaQuery.of(context).size.width >= 1440;

  static bool isMobileOrTablet(BuildContext context) =>
      MediaQuery.of(context).size.width < 1024;

  static T valueForScreen<T>({
    required BuildContext context,
    required T mobile,
    T? tablet,
    T? laptop,
    T? desktop,
  }) {
    final width = MediaQuery.of(context).size.width;
    if (width >= 1440 && desktop != null) return desktop;
    if (width >= 1024 && laptop != null) return laptop;
    if (width >= 768 && tablet != null) return tablet;
    return mobile;
  }
}
