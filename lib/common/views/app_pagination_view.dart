import 'package:flutter/material.dart';

import '../../services/remote/api/src/api_exception.dart';
import '../constants/app_strings_constants.dart';
import '../states/pagination_state.dart';
import '../widgets/custom_circular_progress_indicator.dart';
import '../widgets/custom_sized_boxes.dart';
import '../widgets/custom_text_widgets.dart';
import 'app_error_view.dart';

class AppPaginationView<T> extends StatefulWidget {
  /// ----------------------------------------------------------
  /// PRIVATE BASE CONSTRUCTOR
  /// ----------------------------------------------------------
  const AppPaginationView._({
    super.key,
    required this.state,
    this.initialBuilder,
    this.loadingBuilder,
    this.errorBuilder,
    this.emptyBuilder,
    this.widgetBuilder,
    this.builder,
    this.separatorBuilder,
    this.onFirstPageRefresh,
    this.onNextPageRefresh,
    this.onPageEndReached,
    this.listViewPadding,
    this.scrollPosition,
    this.cacheExtent,
    this.scrollDirection = Axis.vertical,
    this.wantKeepAlive = false,
  });

  /// ----------------------------------------------------------
  /// LIST MODE (requires widgetBuilder)
  /// ----------------------------------------------------------
  const AppPaginationView.list({
    Key? key,
    required PaginationState state,
    required Widget Function(T item, ScrollController controller, int index)
    itemBuilder,
    Widget? initialBuilder,
    Widget? loadingBuilder,
    Widget Function(ApiException exception)? errorBuilder,
    Widget? emptyBuilder,
    Widget? separatorBuilder,
    VoidCallback? onFirstPageRefresh,
    VoidCallback? onNextPageRefresh,
    VoidCallback? onPageEndReached,
    EdgeInsetsGeometry? listViewPadding,
    ValueChanged<ScrollPosition>? scrollPosition,
    double? cacheExtent,
    Axis scrollDirection = Axis.vertical,
    bool wantKeepAlive = false,
  }) : this._(
         key: key,
         state: state,
         widgetBuilder: itemBuilder,
         builder: null,
         initialBuilder: initialBuilder,
         loadingBuilder: loadingBuilder,
         errorBuilder: errorBuilder,
         emptyBuilder: emptyBuilder,
         separatorBuilder: separatorBuilder,
         onFirstPageRefresh: onFirstPageRefresh,
         onNextPageRefresh: onNextPageRefresh,
         onPageEndReached: onPageEndReached,
         listViewPadding: listViewPadding,
         scrollPosition: scrollPosition,
         cacheExtent: cacheExtent,
         scrollDirection: scrollDirection,
         wantKeepAlive: wantKeepAlive,
       );

  /// ----------------------------------------------------------
  /// CUSTOM MODE (requires builder)
  /// ----------------------------------------------------------
  const AppPaginationView.custom({
    Key? key,
    required PaginationState state,
    required Widget Function(List<T> data, ScrollController controller) builder,
    Widget? initialBuilder,
    Widget? loadingBuilder,
    Widget Function(ApiException exception)? errorBuilder,
    Widget? emptyBuilder,
    VoidCallback? onFirstPageRefresh,
    VoidCallback? onNextPageRefresh,
    VoidCallback? onPageEndReached,
    EdgeInsetsGeometry? listViewPadding,
    ValueChanged<ScrollPosition>? scrollPosition,
    double? cacheExtent,
    Axis scrollDirection = Axis.vertical,
    bool wantKeepAlive = false,
  }) : this._(
         key: key,
         state: state,
         builder: builder,
         widgetBuilder: null,
         initialBuilder: initialBuilder,
         loadingBuilder: loadingBuilder,
         errorBuilder: errorBuilder,
         emptyBuilder: emptyBuilder,
         onFirstPageRefresh: onFirstPageRefresh,
         onNextPageRefresh: onNextPageRefresh,
         onPageEndReached: onPageEndReached,
         listViewPadding: listViewPadding,
         scrollPosition: scrollPosition,
         cacheExtent: cacheExtent,
         scrollDirection: scrollDirection,
         wantKeepAlive: wantKeepAlive,
       );

  // ----------------------------------------------------------
  // PROPERTIES
  // ----------------------------------------------------------

  final PaginationState state;
  final Widget? initialBuilder;
  final Widget? loadingBuilder;
  final Widget Function(ApiException exception)? errorBuilder;
  final Widget? emptyBuilder;
  final Widget Function(T data, ScrollController controller, int index)?
  widgetBuilder;
  final Widget Function(List<T> data, ScrollController controller)? builder;
  final Widget? separatorBuilder;
  final VoidCallback? onFirstPageRefresh;
  final VoidCallback? onNextPageRefresh;
  final VoidCallback? onPageEndReached;
  final EdgeInsetsGeometry? listViewPadding;
  final ValueChanged<ScrollPosition>? scrollPosition;
  final double? cacheExtent;
  final Axis scrollDirection;
  final bool wantKeepAlive;

  @override
  State<AppPaginationView<T>> createState() => _AppPaginationViewState<T>();
}

class _AppPaginationViewState<T> extends State<AppPaginationView<T>>
    with AutomaticKeepAliveClientMixin {
  final ScrollController controller = ScrollController();

  @override
  void initState() {
    super.initState();
    controller.addListener(() {
      widget.scrollPosition?.call(controller.position);
      // 🔥 Better page-end detection (safe threshold)
      if (controller.position.pixels >=
          controller.position.maxScrollExtent - 200) {
        widget.onPageEndReached?.call();
      }
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  bool get wantKeepAlive => widget.wantKeepAlive;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    switch (widget.state) {
      case PaginationInitialState():
        return widget.initialBuilder ??
            const Center(child: Text16W500(AppStrings.dataNotFound));
      case PaginationLoadingState():
        return widget.loadingBuilder ?? const CPI();
      case PaginationErrorState(:final exception):
        return widget.errorBuilder?.call(exception) ??
            AppErrorView(
              exception: exception,
              onRefresh: widget.onFirstPageRefresh,
            );
      case PaginationEmptyState():
        return widget.emptyBuilder ??
            const Center(child: Text16W500(AppStrings.dataNotFound));
      case PaginationSuccessState<T>(:final data, :final nextPageStatus):

        // CUSTOM MODE
        if (widget.builder != null) {
          return widget.builder!(data, controller);
        }

        // LIST MODE
        return ListView.separated(
          controller: controller,
          cacheExtent: widget.cacheExtent,
          itemCount: data.length + 1,
          scrollDirection: widget.scrollDirection,
          padding: widget.listViewPadding,
          itemBuilder: (context, index) {
            if (index < data.length) {
              return widget.widgetBuilder!(data[index], controller, index);
            } else {
              switch (nextPageStatus) {
                case NextPageLoading() || NextPageAvailable():
                  return const CPI();
                case NextPageError(:final exception):
                  return AppErrorView(
                    type: ErrorViewType.horizontal,
                    exception: exception,
                    onRefresh: widget.onNextPageRefresh,
                  );
                case NextPageEnd():
                  return const SizedBox.shrink();
              }
            }
          },
          separatorBuilder: (_, _) {
            if (widget.separatorBuilder != null) {
              return widget.separatorBuilder!;
            }
            return widget.scrollDirection == Axis.vertical
                ? const SBH10()
                : const SBW10();
          },
        );
      default:
        return const SizedBox();
    }
  }
}
