import 'package:flutter/material.dart';

extension BuildContextExtensions on BuildContext {
  /// if width is less than 600 then it is mobile
  bool get isMobile => MediaQuery.of(this).size.width < 600;

  /// if width is greater than 600 and less than 1024 then it is tablet
  bool get isTablet =>
      MediaQuery.of(this).size.width >= 600 &&
      MediaQuery.of(this).size.width <= 1024;

  /// if width is greater than 1024 then it is desktop
  bool get isDesktop => MediaQuery.of(this).size.width > 1024;

  bool get isLight => Theme.of(this).brightness == Brightness.light;

  TextTheme get textTheme => Theme.of(this).textTheme;

  double get width => MediaQuery.sizeOf(this).width;

  double get height => MediaQuery.sizeOf(this).height;
}
