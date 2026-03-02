import 'package:flutter/material.dart';

import '../extensions/context_extension.dart';

class CustomViewportDetector extends StatefulWidget {
  final Widget Function(BuildContext context, bool isVisible) builder;
  final ScrollController scrollController;

  const CustomViewportDetector({
    super.key,
    required this.builder,
    required this.scrollController,
  });

  @override
  State<CustomViewportDetector> createState() => _CustomViewportDetectorState();
}

class _CustomViewportDetectorState extends State<CustomViewportDetector> {
  final GlobalKey _key = GlobalKey();
  final ValueNotifier<bool> _isVisibleNotifier = ValueNotifier<bool>(false);

  bool _frameScheduled = false;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkVisibility();
    });

    widget.scrollController.addListener(_scheduleVisibilityCheck);
  }

  @override
  void dispose() {
    widget.scrollController.removeListener(_scheduleVisibilityCheck);

    _isVisibleNotifier.dispose();

    super.dispose();
  }

  void _scheduleVisibilityCheck() {
    if (_frameScheduled) return;
    _frameScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _frameScheduled = false;
      _checkVisibility();
    });
  }

  void _checkVisibility() {
    final context = _key.currentContext;
    if (context == null) return;

    final renderBox = context.findRenderObject() as RenderBox?;
    if (renderBox == null || !renderBox.hasSize) return;

    final size = renderBox.size;
    final position = renderBox.localToGlobal(Offset.zero);

    final screenHeight = context.height;
    final screenWidth = context.width;

    final visibleTop = position.dy.clamp(0.0, screenHeight);
    final visibleBottom = (position.dy + size.height).clamp(0.0, screenHeight);
    final visibleHeight = visibleBottom - visibleTop;

    final visibleLeft = position.dx.clamp(0.0, screenWidth);
    final visibleRight = (position.dx + size.width).clamp(0.0, screenWidth);
    final visibleWidth = visibleRight - visibleLeft;

    final visibleArea = visibleHeight * visibleWidth;
    final totalArea = size.height * size.width;
    final visibilityRatio = visibleArea / totalArea;

    final isNowVisible = visibilityRatio >= 0.5;

    if (_isVisibleNotifier.value != isNowVisible) {
      _isVisibleNotifier.value = isNowVisible;
    }
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: _isVisibleNotifier,
      builder: (context, isVisible, child) {
        return KeyedSubtree(
          key: _key,
          child: widget.builder(context, isVisible),
        );
      },
    );
  }
}
