import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../theme/app_font_size.dart';
import '../../utils/custom_cache_manager.dart';

class CustomSvgNetworkImage extends StatefulWidget {
  const CustomSvgNetworkImage({
    super.key,
    required this.imagePath,
    this.onTap,
    this.size,
    this.color,
    this.errorWidget,
    this.placeHolder,
  });

  final String imagePath;
  final GestureTapCallback? onTap;
  final double? size;
  final Color? color;
  final Widget? errorWidget;
  final Widget? placeHolder;

  @override
  State<CustomSvgNetworkImage> createState() => _CustomSvgNetworkImageState();
}

class _CustomSvgNetworkImageState extends State<CustomSvgNetworkImage> {
  final ValueNotifier<Uint8List?> _bytes = ValueNotifier(null);
  final ValueNotifier<bool> _isLoading = ValueNotifier(true);

  @override
  void initState() {
    super.initState();

    MyCacheManager.fetchBytes(widget.imagePath)
        .then((data) {
          _bytes.value = data;
          _isLoading.value = false;
        })
        .catchError((_) {
          _isLoading.value = false;
        });
  }

  @override
  void dispose() {
    _bytes.dispose();
    _isLoading.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: _isLoading,
      builder: (context, loading, _) {
        if (loading) {
          return widget.placeHolder ?? const SizedBox.shrink();
        }

        return ValueListenableBuilder<Uint8List?>(
          valueListenable: _bytes,
          builder: (context, data, _) {
            if (data == null) {
              return widget.errorWidget ?? const SizedBox.shrink();
            }

            return InkWell(
              onTap: widget.onTap,
              child: SvgPicture.memory(
                data,
                height: widget.size ?? AppSize.s24,
                width: widget.size ?? AppSize.s24,
                colorFilter: widget.color != null
                    ? ColorFilter.mode(widget.color!, BlendMode.srcIn)
                    : null,
              ),
            );
          },
        );
      },
    );
  }
}
