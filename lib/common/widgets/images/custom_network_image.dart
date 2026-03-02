import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../constants/aspect_ratio_constants.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_geometry.dart';
import 'custom_network_image_holder.dart';

class CustomNetworkImage extends StatelessWidget {
  const CustomNetworkImage({
    super.key,
    required this.imageUrl,
    this.height,
    this.width,
    this.fit = BoxFit.cover,
    this.borderRadius = AppBorderRadius.a5,
    this.onTap,
    this.aspectRatio = AspectRatioConstants.square,
  });

  final String imageUrl;
  final double? height;
  final double? width;
  final BoxFit? fit;
  final BorderRadius borderRadius;
  final GestureTapCallback? onTap;
  final double aspectRatio;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      borderRadius: borderRadius,
      child: InkWell(
        onTap: onTap,
        borderRadius: borderRadius,
        child: ClipRRect(
          borderRadius: borderRadius,
          child: Builder(
            builder: (context) {
              if (height != null || width != null) {
                return CachedNetworkImage(
                  fit: fit,
                  height: height,
                  width: width,
                  imageUrl: imageUrl,
                  placeholder: (context, url) {
                    return const CustomNetworkImagePlaceholder();
                  },
                  errorWidget: (context, url, error) {
                    return Container(
                      color: AppColors.lightGrey,
                      child: const Icon(
                        Icons.broken_image_rounded,
                        color: AppColors.grey,
                      ),
                    );
                  },
                );
              } else {
                return AspectRatio(
                  aspectRatio: aspectRatio,
                  child: CachedNetworkImage(
                    fit: fit,
                    imageUrl: imageUrl,
                    placeholder: (context, url) {
                      return AspectRatio(
                        aspectRatio: aspectRatio,
                        child: const CustomNetworkImagePlaceholder(),
                      );
                    },
                    errorWidget: (context, url, error) {
                      return AspectRatio(
                        aspectRatio: aspectRatio,
                        child: const DecoratedBox(
                          decoration: BoxDecoration(color: AppColors.lightGrey),
                          child: Icon(
                            Icons.broken_image_rounded,
                            color: AppColors.grey,
                          ),
                        ),
                      );
                    },
                  ),
                );
              }
            },
          ),
        ),
      ),
    );
  }
}
