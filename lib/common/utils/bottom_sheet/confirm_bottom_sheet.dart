import 'package:flutter/material.dart';

import '../../extensions/context_extension.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_font_size.dart';
import '../../theme/app_geometry.dart';
import '../../widgets/buttons/custom_filled_button.dart';
import '../../widgets/buttons/custom_outlined_text_button.dart';
import '../../widgets/custom_sized_boxes.dart';
import '../../widgets/custom_text_widgets.dart';
import '../../widgets/images/custom_svg_image.dart';
import 'custom_bottom_sheet.dart';

class ConfirmSheet extends StatelessWidget {
  const ConfirmSheet({
    super.key,
    required this.onConfirm,
    required this.title,
    required this.message,
    required this.confirmBtnTitle,
    required this.cancelBtnTitle,
    required this.iconPath,
    required this.confirmBtnBgColor,
  });

  final VoidCallback onConfirm;
  final String title;
  final String message;
  final String confirmBtnTitle;
  final String cancelBtnTitle;
  final String iconPath;
  final Color confirmBtnBgColor;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: context.width,
      child: Padding(
        padding: AppEdgeInsets.h20,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              spacing: AppSize.s20,
              children: [
                CustomSvgImage(
                  imagePath: iconPath,
                  size: AppSize.s100,
                  isNetworkImage: true,
                ),

                Text16W500(title),

                Text16W500(
                  message,
                  textAlign: TextAlign.center,
                  color: AppColors.lightTextColor,
                  maxLines: 2,
                ),
                Row(
                  spacing: AppSize.s10,
                  children: [
                    Expanded(
                      child: CustomFilledButton(
                        onPressed: onConfirm,
                        title: confirmBtnTitle,
                        backgroundColor: confirmBtnBgColor,
                        textColor: AppColors.white,
                      ),
                    ),
                    Expanded(
                      child: CustomOutlineTextButton(
                        onTap: () {
                          CustomBottomSheet.closeSheet();
                        },
                        text: cancelBtnTitle,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SBH20(),
          ],
        ),
      ),
    );
  }
}
