import '../../services/remote/api/src/api_exception.dart';

sealed class PageState<T> {
  const PageState();
}

class PageInitialState<T> extends PageState<T> {
  const PageInitialState();
}

class PageLoadingState<T> extends PageState<T> {
  const PageLoadingState();
}

class PageEmptyState<T> extends PageState<T> {
  const PageEmptyState();
}

class PageLoadedState<T> extends PageState<T> {
  final T model;

  PageLoadedState(this.model);
}

class PageErrorState<T> extends PageState<T> {
  final ApiException exception;

  PageErrorState(this.exception);
}
