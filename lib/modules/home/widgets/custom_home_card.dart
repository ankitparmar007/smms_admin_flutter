import 'package:flutter/material.dart';

import '../../../common/constants/image_path_constants.dart';
import '../../../common/theme/app_colors.dart';
import '../../../common/theme/app_font_size.dart';
import '../../../common/theme/app_geometry.dart';
import '../../../common/widgets/images/custom_asset_image.dart';

class CustomHomeCard extends StatelessWidget {
  const CustomHomeCard({
    super.key,
    required this.child,
    this.onTap,
    this.padding = AppEdgeInsets.a10,
    this.margin = EdgeInsets.zero,
    this.borderColor,
    this.borderRadius = AppBorderRadius.a10,
    this.height,
    this.width,
  });

  final Widget child;
  final GestureTapCallback? onTap;
  final Color? borderColor;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry? margin;
  final BorderRadius borderRadius;
  final double? height;
  final double? width;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: margin,
      shadowColor: AppColors.white,
      shape: RoundedRectangleBorder(
        borderRadius: borderRadius,
        side: borderColor != null
            ? BorderSide(color: borderColor!)
            : BorderSide.none,
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        borderRadius: borderRadius,
        onTap: onTap,
        child: ClipRRect(
          borderRadius: borderRadius,
          child: Stack(
            children: [
              Positioned(
                right: 0,
                top: 0,
                child: CustomAssetImage(
                  imagePath: PNGImages.mandalaRight,
                  width: AppSize.s50,
                  fit: BoxFit.cover,
                ),
              ),
              Builder(
                builder: (context) {
                  return SizedBox(
                    height: height,
                    width: width,
                    child: Padding(padding: padding, child: child),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
