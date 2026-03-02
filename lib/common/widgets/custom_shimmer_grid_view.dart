import 'package:flutter/widgets.dart';

import '../constants/aspect_ratio_constants.dart';
import '../theme/app_font_size.dart';
import '../theme/app_geometry.dart';
import 'custom_card_shimmer_widget.dart';

class CustomShimmerGridView extends StatelessWidget {
  const CustomShimmerGridView({
    super.key,
    this.itemHeight,
    this.itemBorderRadius = AppBorderRadius.a10,
    this.padding = AppEdgeInsets.a10,
    this.itemCount = 4,
    this.aspectRatio = AspectRatioConstants.square,
  });

  final double? itemHeight;
  final int itemCount;
  final BorderRadiusGeometry itemBorderRadius;
  final EdgeInsetsGeometry? padding;
  final double aspectRatio;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: AppSize.s10,
        crossAxisSpacing: AppSize.s10,
        childAspectRatio: aspectRatio,
      ),
      padding: padding,
      itemCount: itemCount,
      itemBuilder: (context, index) => CustomCardShimmerWidget(
        height: itemHeight,
        borderRadius: itemBorderRadius,
        aspectRatio: aspectRatio,
      ),
    );
  }
}
