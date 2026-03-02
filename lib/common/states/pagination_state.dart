import '../../services/remote/api/src/api_exception.dart';

sealed class PaginationState<T> {
  final int page;
  final int limit;

  const PaginationState({this.page = 1, this.limit = 20});
}

class PaginationInitialState<T> extends PaginationState<T> {
  const PaginationInitialState();
}

class PaginationLoadingState<T> extends PaginationState<T> {
  const PaginationLoadingState();
}

class PaginationEmptyState<T> extends PaginationState<T> {
  const PaginationEmptyState();
}

class PaginationErrorState<T> extends PaginationState<T> {
  final ApiException exception;

  const PaginationErrorState(this.exception);
}

class PaginationSuccessState<T> extends PaginationState<T> {
  final List<T> data;
  final NextPageStatus nextPageStatus;

  const PaginationSuccessState({
    required this.data,
    super.page,
    super.limit,
    this.nextPageStatus = const NextPageAvailable(),
  });

  PaginationSuccessState copyWith({
    List<T>? data,
    NextPageStatus? nextPageStatus,
  }) {
    return PaginationSuccessState(
      data: data ?? this.data,
      nextPageStatus: nextPageStatus ?? this.nextPageStatus,
    );
  }
}

sealed class NextPageStatus {
  const NextPageStatus();
}

class NextPageAvailable extends NextPageStatus {
  const NextPageAvailable();
}

class NextPageLoading extends NextPageStatus {
  const NextPageLoading();
}

class NextPageEnd extends NextPageStatus {
  const NextPageEnd();
}

class NextPageError extends NextPageStatus {
  final ApiException exception;

  const NextPageError(this.exception);
}
