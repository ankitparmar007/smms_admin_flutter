import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_font_size.dart';
import '../custom_card.dart';
import '../custom_text_widgets.dart';

class CustomOutlineTextButton extends StatelessWidget {
  const CustomOutlineTextButton({
    super.key,
    this.onTap,

    this.iconSize,
    this.color = AppColors.black,
    required this.text,
  });

  final GestureTapCallback? onTap;

  final double? iconSize;
  final Color color;
  final String text;

  @override
  Widget build(BuildContext context) {
    return CustomCard(
      onTap: () {
        onTap?.call();
      },
      height: AppSize.s40,
      borderColor: color,

      padding: EdgeInsets.zero,
      child: Center(
        child: Text16W400(text, color: color, textAlign: TextAlign.center),
      ),
    );
  }
}
