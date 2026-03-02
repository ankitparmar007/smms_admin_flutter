import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_font_size.dart';

class CustomBackButton extends StatelessWidget {
  const CustomBackButton({super.key, this.onTap});

  final GestureTapCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: AppSize.s25,
      height: AppSize.s25,
      child: FloatingActionButton(
        heroTag: null,
        backgroundColor: AppColors.white,
        elevation: 0,
        onPressed: onTap,
        shape: const CircleBorder(),
        child: Icon(
          Icons.arrow_back,
          size: AppSize.s18, // important
          color: AppColors.kAppColor,
        ),
      ),
    );
  }
}
