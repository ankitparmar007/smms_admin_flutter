import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_font_size.dart';
import '../theme/app_geometry.dart';
import 'custom_sized_boxes.dart';
import 'custom_text_widgets.dart';

class AddressTextWidget extends StatelessWidget {
  const AddressTextWidget({
    super.key,
    required this.title,
    required this.value,
  });

  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        Text14W500(title),
        const SBH5(),
        Container(
          width: double.infinity,
          height: AppSize.s50,
          padding: AppEdgeInsets.h10,
          alignment: Alignment.centerLeft,
          decoration: BoxDecoration(
            color: AppColors.grey.withValues(alpha: 0.1),
            borderRadius: AppBorderRadius.a15,
            border: Border.all(color: AppColors.grey),
          ),
          child: Text14W500(value.isEmpty ? '-' : value, color: AppColors.grey),
        ),
      ],
    );
  }
}
