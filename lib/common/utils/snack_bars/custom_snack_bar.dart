import 'package:flutter/material.dart';

import '../../keys/app_keys.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_font_size.dart';
import '../../theme/app_geometry.dart';
import '../../widgets/custom_text_widgets.dart';

class Snack {
  static void _show({
    required String title,
    required Color color,
    required Color textColor,
    required String message,
  }) {
    AppKeys.scaffoldMessengerKey.currentState?.showSnackBar(
      SnackBar(
        duration: const Duration(seconds: 3),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSize.s10),
        ),
        backgroundColor: color,
        padding: AppEdgeInsets.a10,
        content: Column(
          crossAxisAlignment: .center,
          spacing: AppSize.s10,
          children: [
            Text16W500(title, color: textColor),
            Text12W500(message, color: AppColors.black),
          ],
        ),
      ),
    );
  }

  static void success(String message) {
    _show(
      title: 'Success !!',
      message: message,
      color: AppColors.successColor,
      textColor: AppColors.alertGreen,
    );
  }

  static void error(String message, {String title = 'Error !!'}) {
    _show(
      title: title,
      message: message,
      color: AppColors.errorColor,
      textColor: AppColors.alertRed,
    );
  }
}
