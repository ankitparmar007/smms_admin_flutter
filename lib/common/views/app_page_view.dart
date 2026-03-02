import 'package:flutter/material.dart';

import '../../services/remote/api/api.dart';
import '../constants/app_strings_constants.dart';
import '../states/page_state.dart';
import '../widgets/custom_circular_progress_indicator.dart';
import '../widgets/custom_text_widgets.dart';
import 'app_error_view.dart';

class AppPageView<T> extends StatelessWidget {
  const AppPageView({
    super.key,
    required this.state,
    this.initialBuilder,
    this.loadingBuilder,
    this.errorBuilder,
    this.emptyBuilder,
    required this.widgetBuilder,
    this.onRefresh,
  });

  final PageState state;
  final Widget? initialBuilder;
  final Widget? loadingBuilder;
  final Widget Function(ApiException)? errorBuilder;
  final Widget? emptyBuilder;
  final Widget Function(T data) widgetBuilder;
  final VoidCallback? onRefresh;

  @override
  Widget build(BuildContext context) {
    switch (state) {
      case PageInitialState():
        return initialBuilder ??
            const Center(child: Text16W500(AppStrings.dataNotFound));
      case PageLoadingState():
        return loadingBuilder ?? const CPI();
      case PageEmptyState():
        return emptyBuilder ??
            const Center(child: Text16W500(AppStrings.dataNotFound));
      case PageErrorState(:final exception):
        return errorBuilder?.call(exception) ??
            AppErrorView(exception: exception, onRefresh: onRefresh);
      case PageLoadedState<T>(:final model):
        return widgetBuilder(model);
      default:
        return const SizedBox();
    }
  }
}
