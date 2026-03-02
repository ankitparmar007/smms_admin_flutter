import 'package:flutter/widgets.dart';

import '../theme/app_colors.dart';
import '../theme/app_geometry.dart';
import 'custom_shimmer_widget.dart';

class CustomCardShimmerWidget extends StatelessWidget {
  const CustomCardShimmerWidget({
    super.key,
    this.height,
    this.borderRadius = AppBorderRadius.a20,
    this.width = double.infinity,
    this.margin = EdgeInsets.zero,
    this.aspectRatio,
  });

  final double? height;
  final BorderRadiusGeometry borderRadius;
  final double width;
  final EdgeInsetsGeometry? margin;
  final double? aspectRatio;

  @override
  Widget build(BuildContext context) {
    return Builder(
      builder: (context) {
        if (aspectRatio != null) {
          return CustomShimmerWidget(
            child: AspectRatio(
              aspectRatio: aspectRatio!,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: borderRadius,
                  color: AppColors.white,
                ),
              ),
            ),
          );
        } else {
          return CustomShimmerWidget(
            child: Container(
              height: height,
              width: width,
              margin: margin,
              decoration: BoxDecoration(
                borderRadius: borderRadius,
                color: AppColors.white,
              ),
            ),
          );
        }
      },
    );
  }
}
