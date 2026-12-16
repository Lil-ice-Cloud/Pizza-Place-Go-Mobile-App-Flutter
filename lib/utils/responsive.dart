import 'package:flutter/material.dart';

/// Responsive breakpoint helper supporting phones, compact tablets, and wide tablets.
class Responsive {
  const Responsive(this.width, this.height);

  factory Responsive.of(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return Responsive(size.width, size.height);
  }

  final double width;
  final double height;

  bool get isPhone => width < 600;
  bool get isTablet => width >= 600;
  bool get isWideTablet => width >= 960;

  int get menuGridColumns {
    if (width >= 1060) return 3;
    if (width >= 600) return 2;
    return 1;
  }

  double get horizontalPadding => isWideTablet
      ? 32
      : isTablet
          ? 24
          : 20;

  double get bottomContentPadding => isTablet ? 32 : 114;
}
