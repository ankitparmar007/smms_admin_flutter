import 'package:flutter/material.dart';

import '../constants/aspect_ratio_constants.dart';
import '../theme/app_font_size.dart';
import '../theme/app_geometry.dart';
import 'custom_line_indicator.dart';

class CustomPageViewBuilder extends StatefulWidget {
  const CustomPageViewBuilder({
    super.key,
    required this.builder,
    required this.length,
    this.height,
    this.pagePadding = AppEdgeInsets.a5,
    this.contentPadding = AppEdgeInsets.a5,
    this.showIndicator = true,
    this.curve = 0.3,
    this.viewFraction = 1,
    this.aspectRatio = AspectRatioConstants.square,
  });

  final Widget? Function(
    BuildContext context,
    int index,
    PageController controller,
  )
  builder;
  final int length;
  final double? height;
  final bool showIndicator;
  final EdgeInsetsGeometry pagePadding;
  final EdgeInsetsGeometry contentPadding;
  final double curve;
  final double viewFraction;
  final double aspectRatio;

  @override
  State<CustomPageViewBuilder> createState() => _CustomPageViewBuilderState();
}

class _CustomPageViewBuilderState extends State<CustomPageViewBuilder> {
  late final PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(
      initialPage: 0,
      viewportFraction: widget.viewFraction,
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: AppSize.s10,
      children: [
        Padding(
          padding: widget.pagePadding,
          child: AspectRatio(
            aspectRatio: widget.aspectRatio,
            child: PageView.builder(
              itemCount: widget.length,
              controller: _pageController,
              padEnds: !(widget.viewFraction < 1),
              itemBuilder: (context, index) {
                return Padding(
                  padding: widget.contentPadding,
                  child: AnimatedBuilder(
                    animation: _pageController,
                    builder: (context, child) {
                      double value = 1;
                      if (_pageController.position.haveDimensions) {
                        value = _pageController.page! - index;
                        value = (1 - (value.abs() * widget.curve)).clamp(
                          0.0,
                          1.0,
                        );
                      }
                      return Center(
                        child: Transform.scale(
                          scale: widget.viewFraction < 1
                              ? 1.0
                              : Curves.easeInOut.transform(value),
                          alignment: Alignment.center,
                          child: child,
                        ),
                      );
                    },
                    child: widget.builder(context, index, _pageController),
                  ),
                );
              },
            ),
          ),
        ),
        if (widget.showIndicator && widget.length > 1) ...[
          CustomLineIndicator(
            itemCount: widget.length,
            pageController: _pageController,
          ),
        ],
      ],
    );
  }
}
