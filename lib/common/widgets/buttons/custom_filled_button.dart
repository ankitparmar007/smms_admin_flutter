import 'package:flutter/material.dart';

import '../../theme/app_font_size.dart';

class CustomFilledButton extends StatelessWidget {
  const CustomFilledButton({
    super.key,
    this.onPressed,
    this.height,
    this.width,
    required this.title,
    this.backgroundColor,
    this.textColor,
  });

  final String title;
  final VoidCallback? onPressed;
  final double? height;
  final double? width;
  final Color? backgroundColor;
  final Color? textColor;

  @override
  Widget build(BuildContext context) {
    late Size size;
    if (width != null) {
      size = Size(width!, height ?? AppSize.s40);
    } else {
      size = Size.fromHeight(height ?? AppSize.s40);
    }
    return ElevatedButton(
      onPressed: onPressed,
      style: Theme.of(context).elevatedButtonTheme.style?.copyWith(
        backgroundColor: WidgetStatePropertyAll(backgroundColor),
        foregroundColor: WidgetStatePropertyAll(textColor),
        fixedSize: WidgetStatePropertyAll(size),
      ),
      child: Text(title, textAlign: TextAlign.center),
    );
  }
}
