import 'package:flutter/material.dart';

import '../../../common/theme/app_colors.dart';
import '../../../common/theme/app_font_size.dart';
import '../../../common/theme/app_geometry.dart';

class CustomMenuButton extends StatelessWidget {
  const CustomMenuButton({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Scaffold.of(context).openDrawer();
      },
      child: Container(
        height: AppSize.s25,
        width: AppSize.s25,
        decoration: const BoxDecoration(
          color: AppColors.white,
          borderRadius: AppBorderRadius.a5,
        ),
        child: Icon(Icons.menu, color: AppColors.kAppColor, size: AppSize.s20),
      ),
    );
  }
}
