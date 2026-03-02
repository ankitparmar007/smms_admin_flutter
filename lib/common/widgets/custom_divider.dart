import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class CD extends StatelessWidget {
  const CD({super.key, this.height});

  final double? height;

  @override
  Widget build(BuildContext context) {
    return Divider(color: AppColors.lightGrey, height: height);
  }
}
