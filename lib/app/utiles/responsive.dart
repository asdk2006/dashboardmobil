import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Responsive {
  static bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.width < 768;

  static bool isTablet(BuildContext context) =>
      MediaQuery.of(context).size.width >= 768 &&
      MediaQuery.of(context).size.width < 1024;

  static bool isDesktop(BuildContext context) =>
      MediaQuery.of(context).size.width >= 1024;

  static double width(BuildContext context) =>
      MediaQuery.of(context).size.width;

  static double height(BuildContext context) =>
      MediaQuery.of(context).size.height;

  // Adaptive padding
  static EdgeInsets pagePadding(BuildContext context) {
    if (isMobile(context)) {
      return EdgeInsets.all(16.w);
    } else if (isTablet(context)) {
      return EdgeInsets.all(20.w);
    } else {
      return EdgeInsets.all(24.w);
    }
  }

  // Adaptive spacing
  static double spacing(BuildContext context, {double mobile = 16, double tablet = 20, double desktop = 24}) {
    if (isMobile(context)) {
      return mobile.w;
    } else if (isTablet(context)) {
      return tablet.w;
    } else {
      return desktop.w;
    }
  }

  // Grid columns
  static int gridColumns(BuildContext context, {int mobile = 1, int tablet = 2, int desktop = 4}) {
    if (isMobile(context)) {
      return mobile;
    } else if (isTablet(context)) {
      return tablet;
    } else {
      return desktop;
    }
  }

  // Font size adapter
  static double fontSize(BuildContext context, {double mobile = 14, double tablet = 15, double desktop = 16}) {
    if (isMobile(context)) {
      return mobile.sp;
    } else if (isTablet(context)) {
      return tablet.sp;
    } else {
      return desktop.sp;
    }
  }
}

class ResponsiveBuilder extends StatelessWidget {
  final Widget Function(BuildContext context) mobile;
  final Widget Function(BuildContext context)? tablet;
  final Widget Function(BuildContext context)? desktop;

  const ResponsiveBuilder({
    super.key,
    required this.mobile,
    this.tablet,
    this.desktop,
  });

  @override
  Widget build(BuildContext context) {
    if (Responsive.isDesktop(context)) {
      return desktop?.call(context) ?? tablet?.call(context) ?? mobile(context);
    } else if (Responsive.isTablet(context)) {
      return tablet?.call(context) ?? mobile(context);
    } else {
      return mobile(context);
    }
  }
}