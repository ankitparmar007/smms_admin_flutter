import 'package:flutter/material.dart';

import '../theme/app_font_size.dart';
import '../theme/app_geometry.dart';
import '../utils/dialogs/custom_dialog.dart';
import 'buttons/custom_back_button.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final List<Widget>? actions;

  const CustomAppBar({
    super.key,
    required this.title,
    this.actions,
    this.backgroundColor,
    this.leadingIconColor,
  });

  final Color? backgroundColor;
  final Color? leadingIconColor;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leading: const UnconstrainedBox(
        child: CustomBackButton(onTap: CustomDialog.closeScreen),
      ),
      shape: const RoundedRectangleBorder(borderRadius: AppBorderRadius.b20),
      title: Text(title),
      backgroundColor: backgroundColor,
      actions: actions,
      centerTitle: false,
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(AppSize.s45);
}
