import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../custom_shimmer_widget.dart';

class CustomNetworkImagePlaceholder extends StatelessWidget {
  const CustomNetworkImagePlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(color: AppColors.lightGrey),

      child: CustomShimmerWidget(
        baseColor: Colors.grey.shade400,
        child: const UnconstrainedBox(
          child: Icon(Icons.image, color: AppColors.kAppColor),
        ),
      ),
    );
  }
}
