import 'package:flutter/material.dart';

import '../../keys/app_keys.dart';
import '../../theme/app_colors.dart';
import 'confirm_bottom_sheet.dart';

class CustomBottomSheet {
  /// Method to show bottom sheet
  static void showBottomSheet({
    required Widget Function(BuildContext) builder,
  }) {
    showModalBottomSheet(
      context: AppKeys.navigatorKey.currentContext!,
      useSafeArea: true,
      showDragHandle: true,
      isScrollControlled: true,
      useRootNavigator: true,
      sheetAnimationStyle: const AnimationStyle(duration: Durations.medium4),
      builder: builder,
    );
  }

  static void closeSheet() {
    final canPop = Navigator.of(AppKeys.navigatorKey.currentContext!).canPop();
    if (canPop) {
      Navigator.of(AppKeys.navigatorKey.currentContext!).pop();
    }
  }

  static void showCustomSheet({
    required Widget Function(BuildContext) builder,
  }) {
    Navigator.of(AppKeys.navigatorKey.currentContext!).push(
      PageRouteBuilder(
        opaque: false,
        barrierDismissible: true,
        barrierColor: Colors.black54,
        pageBuilder: (context, animation, _) {
          return GestureDetector(
            onTap: () => Navigator.pop(AppKeys.navigatorKey.currentContext!),
            child: Material(color: Colors.transparent, child: builder(context)),
          );
        },
        transitionsBuilder: (_, animation, secondaryAnimation, child) {
          final tween = Tween(
            begin: const Offset(0, 1),
            end: Offset.zero,
          ).chain(CurveTween(curve: Curves.easeOutCubic));

          return SlideTransition(
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    );
  }

  static void showConfirmSheet({
    required String title,
    required String iconPath,
    required String message,
    String confirmText = 'Ok',
    String cancelText = 'Cancel',
    required VoidCallback onConfirm,
    Color confirmBtnBgColor = AppColors.kAppColor,
  }) {
    showBottomSheet(
      builder: (context) => UnconstrainedBox(
        constrainedAxis: Axis.horizontal,
        child: ConfirmSheet(
          title: title,
          onConfirm: onConfirm,
          message: message,
          confirmBtnTitle: confirmText,
          cancelBtnTitle: cancelText,
          iconPath: iconPath,
          confirmBtnBgColor: confirmBtnBgColor,
        ),
      ),
    );
  }
}
