import 'package:flutter/material.dart';

class CustomPageViewViewportDetector extends StatefulWidget {
  final int pageIndex;
  final PageController pageController;
  final Widget Function(BuildContext context, bool isVisible) builder;

  const CustomPageViewViewportDetector({
    super.key,
    required this.pageIndex,
    required this.pageController,
    required this.builder,
  });

  @override
  State<CustomPageViewViewportDetector> createState() =>
      _CustomPageViewViewportDetectorState();
}

class _CustomPageViewViewportDetectorState
    extends State<CustomPageViewViewportDetector> {
  final ValueNotifier<bool> _isVisibleNotifier = ValueNotifier<bool>(false);

  @override
  void initState() {
    super.initState();
    widget.pageController.addListener(_onPageScroll);
    WidgetsBinding.instance.addPostFrameCallback((_) => _onPageScroll());
  }

  @override
  void dispose() {
    widget.pageController.removeListener(_onPageScroll);
    _isVisibleNotifier.dispose();
    super.dispose();
  }

  void _onPageScroll() {
    final currentPage = widget.pageController.page;
    if (currentPage == null) return;

    final difference = (currentPage - widget.pageIndex).abs();
    final isNowVisible = difference < 0.5;

    if (_isVisibleNotifier.value != isNowVisible) {
      _isVisibleNotifier.value = isNowVisible;
    }
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: _isVisibleNotifier,
      builder: (context, isVisible, child) {
        return widget.builder(context, isVisible);
      },
    );
  }
}
