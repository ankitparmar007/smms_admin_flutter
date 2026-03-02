import 'package:flutter/material.dart';

import '../../services/remote/api/api.dart';
import '../constants/app_strings_constants.dart';
import '../theme/app_font_size.dart';
import '../theme/app_geometry.dart';
import '../widgets/buttons/custom_filled_button.dart';
import '../widgets/custom_sized_boxes.dart';
import '../widgets/custom_text_widgets.dart';

enum ErrorViewType { vertical, horizontal }

class AppErrorView extends StatelessWidget {
  const AppErrorView({
    super.key,
    required this.exception,
    this.onRefresh,
    this.type = ErrorViewType.vertical,
  });

  final ErrorViewType type;
  final ApiException exception;
  final VoidCallback? onRefresh;

  @override
  Widget build(BuildContext context) {
    switch (type) {
      case ErrorViewType.vertical:
        return SizedBox(
          width: double.infinity,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              const SBH10(),
              Text16W500(exception.message, textAlign: TextAlign.center),
              if (onRefresh != null) ...[
                const SBH10(),
                UnconstrainedBox(
                  child: CustomFilledButton(
                    title: AppStrings.tryAgain,
                    onPressed: onRefresh,
                  ),
                ),
                const SBH10(),
              ],
            ],
          ),
        );
      case ErrorViewType.horizontal:
        return Padding(
          padding: AppEdgeInsets.a10,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text16W500(exception.message),
              const SBW10(),
              UnconstrainedBox(
                child: CustomFilledButton(
                  height: AppSize.s40,
                  title: AppStrings.retry,
                  onPressed: onRefresh,
                ),
              ),
            ],
          ),
        );
    }
  }
}
