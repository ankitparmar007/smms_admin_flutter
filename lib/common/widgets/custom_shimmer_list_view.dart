import 'package:flutter/widgets.dart';

import '../theme/app_geometry.dart';
import 'custom_card_shimmer_widget.dart';
import 'custom_sized_boxes.dart';

class CustomShimmerListView extends StatelessWidget {
  const CustomShimmerListView({
    super.key,
    this.height,
    this.width = double.infinity,
    this.scrollDirection = Axis.horizontal,
    this.borderRadius = AppBorderRadius.a20,
    this.padding = EdgeInsets.zero,
    this.itemCount = 4,
    this.aspectRatio,
  });

  final double? height;
  final double width;
  final Axis scrollDirection;
  final int itemCount;
  final BorderRadiusGeometry borderRadius;
  final EdgeInsetsGeometry? padding;
  final double? aspectRatio;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: padding,
      separatorBuilder: (context, index) =>
          scrollDirection == Axis.horizontal ? const SBW10() : const SBH10(),
      itemCount: itemCount,
      scrollDirection: scrollDirection,
      itemBuilder: (context, index) => CustomCardShimmerWidget(
        width: width,
        height: height,
        borderRadius: borderRadius,
        aspectRatio: aspectRatio,
      ),
    );
  }
}
