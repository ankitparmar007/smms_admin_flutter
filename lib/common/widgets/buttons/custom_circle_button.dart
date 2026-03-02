import 'package:flutter/material.dart';

class CustomCircleButton extends StatelessWidget {
  const CustomCircleButton({
    super.key,
    required this.child,
    this.onPressed,
    this.width,
    this.height,
    this.bgColor,
  });

  final Widget child;
  final VoidCallback? onPressed;
  final double? width;
  final double? height;
  final Color? bgColor;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          foregroundColor: Colors.white,
          visualDensity: VisualDensity.compact,
          padding: EdgeInsets.zero,
          backgroundColor: bgColor,
          shape: const CircleBorder(),
        ),
        child: child,
      ),
    );
  }
}
