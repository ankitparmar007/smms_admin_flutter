import 'package:flutter/material.dart';

import '../constants/aspect_ratio_constants.dart';
import '../theme/app_colors.dart';
import '../theme/app_geometry.dart';
import 'custom_card.dart';
import 'custom_text_widgets.dart';
import 'images/custom_network_image.dart';

class CustomShadedContainer extends StatelessWidget {
  const CustomShadedContainer({
    super.key,
    this.onTap,
    required this.title,
    required this.imageUrl,
  });

  final VoidCallback? onTap;
  final String title;
  final String imageUrl;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: AspectRatioConstants.ultraWide,
      child: CustomCard(
        onTap: onTap,
        padding: EdgeInsets.zero,
        child: Stack(
          children: [
            ClipRRect(
              borderRadius: AppBorderRadius.a10,
              child: CustomNetworkImage(
                aspectRatio: AspectRatioConstants.ultraWide,
                fit: BoxFit.cover,
                imageUrl: imageUrl,
              ),
            ),

            Positioned.fill(
              child: Center(
                child: Text24W400(
                  title,
                  textAlign: TextAlign.center,
                  color: AppColors.kAppColor,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
