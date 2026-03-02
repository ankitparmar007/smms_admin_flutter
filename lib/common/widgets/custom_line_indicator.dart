import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

import '../theme/app_colors.dart';
import '../theme/app_font_size.dart';

class CustomLineIndicator extends StatefulWidget {
  final int itemCount;
  final PageController pageController;
  final Color color;

  const CustomLineIndicator({
    super.key,
    required this.itemCount,
    required this.pageController,
    this.color = AppColors.kAppColor,
  });

  @override
  State<CustomLineIndicator> createState() => _CustomLineIndicatorState();
}

class _CustomLineIndicatorState extends State<CustomLineIndicator> {
  final _currentPage = ValueNotifier<double>(0);

  @override
  void initState() {
    super.initState();
    _currentPage.value = widget.pageController.initialPage.toDouble() + 1;
    widget.pageController.addListener(_updateProgress);
  }

  void _updateProgress() {
    if (!mounted || !widget.pageController.hasClients) return;

    double? page = widget.pageController.page ?? 0;

    _currentPage.value = (page + 1.0).clamp(0, widget.itemCount.toDouble());
  }

  @override
  void dispose() {
    widget.pageController.removeListener(_updateProgress);
    _currentPage.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: _currentPage,
      builder: (context, value, child) {
        return SizedBox(
          width: AppSize.s100,
          height: AppSize.s5,
          child: CustomPaint(
            painter: _ProgressBarPainter(
              progress: value / (widget.itemCount),
              color: widget.color,
            ),
          ),
        );
      },
    );
  }
}

class _ProgressBarPainter extends CustomPainter {
  final double progress;
  final Color color;

  _ProgressBarPainter({required this.progress, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final Paint backgroundPaint = Paint()
      ..color = AppColors.kAppColor.withValues(alpha: 0.2)
      ..style = PaintingStyle.fill
      ..strokeCap = StrokeCap.round;

    final Paint progressPaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill
      ..strokeCap = StrokeCap.round;

    // for Background with fix height and width
    final Radius borderRadius = const Radius.circular(50);
    final RRect backgroundRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, 0, size.width, size.height),
      borderRadius,
    );
    canvas.drawRRect(backgroundRect, backgroundPaint);

    // Draw progress bar
    double progressWidth = progress * size.width;
    final RRect progressRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, 0, progressWidth, size.height),
      borderRadius,
    );
    canvas.drawRRect(progressRect, progressPaint);
  }

  @override
  bool shouldRepaint(covariant _ProgressBarPainter oldDelegate) {
    return oldDelegate.progress != progress || oldDelegate.color != color;
  }
}
