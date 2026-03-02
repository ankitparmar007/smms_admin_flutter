import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../services/remote/api/src/api_client.dart';
import '../../services/remote/api/src/api_exception.dart';
import '../enums/http_method_enum.dart';
import '../models/pagination_response_model.dart';
import '../states/pagination_state.dart';
import '../utils/either.dart';

class FamilyPaginationProvider<T, K> extends Notifier<PaginationState<T>> {
  FamilyPaginationProvider({
    required this.endpoint,
    required this.decode,
    required this.queryPrams,
    this.httpMethod = HttpMethodEnum.get,
  });

  final String endpoint;
  T Function(Map<String, dynamic>) decode;
  Map<String, dynamic>? queryPrams;
  final HttpMethodEnum httpMethod;

  @override
  PaginationState<T> build({bool readImmediately = true}) {
    state = const PaginationLoadingState();
    if (readImmediately) {
      readFirstPage();
    }
    return state;
  }

  Future<void> readFirstPage({Map<String, dynamic>? queryParameters}) async {
    state = const PaginationLoadingState();

    Map<String, dynamic> queryParams = {
      'page': state.page,
      ...?queryPrams,
      ...?queryParameters,
    };

    final res = await _apiHandler(httpMethod: httpMethod, params: queryParams);

    res.fold((l) => state = PaginationErrorState(l), (r) {
      final data = PaginationResponseModel.fromJson(r).data;

      final isEmpty = data.row.isEmpty;

      state = isEmpty
          ? const PaginationEmptyState()
          : PaginationSuccessState<T>(
              data: data.row.map((e) => decode(e)).toList(),
              nextPageStatus: data.count > (state.page * state.limit)
                  ? const NextPageAvailable()
                  : const NextPageEnd(),
              page: state.page + 1,
            );
    });
  }

  Future<void> readNextPage({Map<String, dynamic>? queryParameters}) async {
    final current = state;

    if (current is! PaginationSuccessState<T>) return;
    if (current.nextPageStatus is NextPageLoading ||
        current.nextPageStatus is NextPageEnd) {
      return;
    }

    state = PaginationSuccessState<T>(
      data: current.data,
      page: current.page,
      nextPageStatus: const NextPageLoading(),
    );

    Map<String, dynamic> queryParams = {
      'page': state.page,
      ...?queryPrams,
      ...?queryParameters,
    };

    final res = await _apiHandler(httpMethod: httpMethod, params: queryParams);

    res.fold(
      (l) {
        state = PaginationSuccessState<T>(
          data: current.data,
          page: current.page,
          nextPageStatus: NextPageError(l),
        );
      },
      (r) {
        final data = PaginationResponseModel.fromJson(r).data;

        final newData = data.row.map((e) => decode(e)).toList();

        final combined = [...current.data, ...newData];

        state = PaginationSuccessState<T>(
          data: combined,
          page: current.page + 1,
          nextPageStatus: data.count > (state.page * state.limit)
              ? const NextPageAvailable()
              : const NextPageEnd(),
        );
      },
    );
  }

  void reset() async {
    await readFirstPage();
  }

  Future<void> readAllPage({Map<String, dynamic>? data}) async {
    state = const PaginationLoadingState();

    Map<String, dynamic> queryParams = {'page': 0, ...?queryPrams, ...?data};

    final res = await _apiHandler(httpMethod: httpMethod, params: queryParams);

    res.fold((l) => state = PaginationErrorState(l), (r) {
      final data = PaginationResponseModel.fromJson(r).data;

      final isEmpty = data.row.isEmpty;

      state = isEmpty
          ? const PaginationEmptyState()
          : PaginationSuccessState<T>(
              data: data.row.map((e) => decode(e)).toList(),
              nextPageStatus: data.count > (state.page * state.limit)
                  ? const NextPageAvailable()
                  : const NextPageEnd(),
              page: state.page + 1,
            );
    });
  }

  Future<Either<ApiException, Map<String, dynamic>>> _apiHandler({
    required HttpMethodEnum httpMethod,
    required Map<String, dynamic> params,
  }) async {
    if (httpMethod == HttpMethodEnum.get) {
      return await ref.read(apiClient).get(endpoint, queryParams: params);
    } else {
      return await ref.read(apiClient).post(endpoint, data: params);
    }
  }
}
