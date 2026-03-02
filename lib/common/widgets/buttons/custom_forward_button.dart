import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_font_size.dart';
import '../../theme/app_geometry.dart';

class CustomForwardButton extends StatelessWidget {
  const CustomForwardButton({super.key, this.onTap});

  final GestureTapCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: AppSize.s20,
      height: AppSize.s20,
      child: FloatingActionButton(
        heroTag: null,
        backgroundColor: AppColors.kAppColor,
        elevation: 0,
        onPressed: onTap,
        shape: const RoundedRectangleBorder(borderRadius: AppBorderRadius.a5),
        child: const Icon(
          Icons.arrow_forward_ios_rounded,
          size: 14,
          color: AppColors.white,
        ),
      ),
    );
  }
}
