import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../constants/image_path_constants.dart';
import '../theme/app_colors.dart';
import 'images/custom_svg_image.dart';
import 'text_form_fields/custom_text_form_field.dart';

class CustomSearchBar extends StatelessWidget {
  const CustomSearchBar({
    super.key,
    required this.textEditingController,
    this.onFieldSubmitted,
  });

  final TextEditingController textEditingController;
  final ValueChanged<String>? onFieldSubmitted;

  @override
  Widget build(BuildContext context) {
    return CustomTextFormField(
      controller: textEditingController,
      // autofocus: true,
      style: const TextStyle(color: AppColors.kAppColor, fontSize: 14),
      inputFormatters: [FilteringTextInputFormatter.allow(RegExp('[a-zA-Z]'))],
      maxLength: 40,
      cursorColor: AppColors.kAppColor,
      textInputAction: TextInputAction.search,
      onFieldSubmitted: onFieldSubmitted,
      keyboardType: TextInputType.name,
      hintText: 'Search',
      textCapitalization: TextCapitalization.sentences,
      prefixIcon: const UnconstrainedBox(
        child: CustomSvgImage(
          imagePath: SVGImages.searchIcon,
          isNetworkImage: true,
        ),
      ),
    );
  }
}
