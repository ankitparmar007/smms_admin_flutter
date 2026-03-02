import 'package:flutter/material.dart';

import '../../../common/extensions/context_extension.dart';
import '../../../common/theme/app_font_size.dart';
import '../../../common/widgets/custom_text_widgets.dart';
import '../../../common/widgets/images/custom_svg_image.dart';
import 'custom_home_card.dart';

class CustomFeatureCard extends StatelessWidget {
  const CustomFeatureCard({
    super.key,
    required this.title,
    required this.iconPath,
    this.onTap,
  });

  final String title;
  final String iconPath;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return CustomHomeCard(
      width: context.width,
      onTap: onTap,
      child: Column(
        spacing: AppSize.s5,
        crossAxisAlignment: .start,
        children: [
          CustomSvgImage(imagePath: iconPath, isNetworkImage: true),
          Text14W500(title),
        ],
      ),
    );
  }
}
