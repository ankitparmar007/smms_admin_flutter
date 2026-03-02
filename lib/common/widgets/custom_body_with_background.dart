import 'package:flutter/material.dart';

import '../constants/image_path_constants.dart';
import '../theme/app_colors.dart';
import 'images/custom_asset_image.dart';

class CustomBodyWithBackground extends StatelessWidget {
  const CustomBodyWithBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: Stack(
        fit: StackFit.expand,
        children: [
          ColoredBox(color: AppColors.lightOrange.withValues(alpha: 1)),
          const Opacity(
            opacity: 0.05,
            child: CustomAssetImage(
              imagePath: PNGImages.backgroundImage,
              fit: BoxFit.cover,
            ),
          ),
          // child,
          Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).padding.bottom,
            ),
            child: child,
          ),
        ],
      ),
    );
  }
}
