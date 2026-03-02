import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_geometry.dart';

class CustomCard extends StatelessWidget {
  const CustomCard({
    super.key,
    required this.child,
    this.onTap,
    this.padding = AppEdgeInsets.a10,
    this.margin = EdgeInsets.zero,
    this.borderColor,
    this.borderRadius,
    this.height,
    this.width,
    this.aspectRatio,
  });

  final Widget child;
  final GestureTapCallback? onTap;
  final Color? borderColor;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry? margin;
  final BorderRadius? borderRadius;
  final double? height;
  final double? width;
  final double? aspectRatio;

  @override
  Widget build(BuildContext context) {
    final borderRadius = this.borderRadius ?? AppBorderRadius.a10;
    return Card(
      margin: margin,
      shadowColor: AppColors.white,
      shape: RoundedRectangleBorder(
        borderRadius: borderRadius,
        side: borderColor != null
            ? BorderSide(color: borderColor!)
            : BorderSide.none,
      ),
      child: InkWell(
        borderRadius: borderRadius,
        onTap: onTap,
        child: Builder(
          builder: (context) {
            if (aspectRatio != null) {
              return AspectRatio(
                aspectRatio: aspectRatio!,
                child: Padding(padding: padding, child: child),
              );
            } else {
              return SizedBox(
                height: height,
                width: width,
                child: Padding(padding: padding, child: child),
              );
            }
          },
        ),
      ),
    );
  }
}
