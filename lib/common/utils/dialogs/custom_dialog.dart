import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../keys/app_keys.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_geometry.dart';
import 'loading_dialog.dart';

class CustomDialog {
  static void _showDialog({
    required Widget child,
    bool onWillPop = true,
    bool barrierDismissible = true,
  }) {
    showDialog(
      context: AppKeys.navigatorKey.currentContext!,
      barrierDismissible: barrierDismissible,
      useRootNavigator: false,
      builder: (context) => PopScope(
        canPop: onWillPop,
        child: Dialog(
          shape: const RoundedRectangleBorder(borderRadius: AppBorderRadius.a5),
          backgroundColor: Colors.transparent,
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: AppBorderRadius.a10,
              boxShadow: [
                BoxShadow(
                  color: AppColors.black.withValues(alpha: 0.1),
                  blurRadius: 15,
                  offset: const Offset(5, 5),
                ),
              ],
            ),
            child: child,
          ),
        ),
      ),
    );
  }

  ///Generic dialog, pass any widget!
  static void dialog({
    required Widget child,
    bool barrierDismissible = true,
    bool onWillPop = true,
  }) {
    _showDialog(
      child: child,
      barrierDismissible: barrierDismissible,
      onWillPop: onWillPop,
    );
  }

  ///Call to close any open screen using go router!
  static void closeScreen() {
    final canPop = AppKeys.navigatorKey.currentContext!.canPop();
    if (canPop) {
      AppKeys.navigatorKey.currentContext?.pop();
    } else {
      ///AppKeys.navigatorKey.currentContext!.go(HomeView.path);
    }
  }

  ///Call to close any open dialog using navigator 1.0!
  static void closeDialog() {
    final canPop = Navigator.of(AppKeys.navigatorKey.currentContext!).canPop();
    if (canPop) {
      Navigator.of(AppKeys.navigatorKey.currentContext!).pop();
    }
  }

  ///Pre defined loading dialog
  static void loading({required String message}) {
    _showDialog(
      child: LoadingDialog(message: message),
      barrierDismissible: false,
      onWillPop: false,
    );
  }

  static void confirmDialog({
    String? title,
    required String middleText,
    required String confirmTitle,
    VoidCallback? onPressed,
  }) {
    _showDialog(
      barrierDismissible: false,
      child: Padding(
        padding: AppEdgeInsets.a20,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              title ?? 'Attention !',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 12),
            Text(middleText, textAlign: TextAlign.center),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const TextButton(onPressed: closeDialog, child: Text('Cancel')),
                const SizedBox(width: 12),
                ElevatedButton(
                  onPressed: () {
                    closeDialog();
                    if (onPressed != null) onPressed();
                  },
                  child: Text(confirmTitle),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  static Future<void> cancelDialog() async {
    closeDialog();
  }
}
