import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../services/remote/api/src/api_client.dart';
import '../../services/remote/api/src/api_exception.dart';
import '../models/common_response_model.dart';
import '../models/page_response_model.dart';
import '../states/page_state.dart';

class PageProvider<T> extends Notifier<PageState<T>> {
  PageProvider({
    required this.endpoint,
    this.decode,
    this.fullDecode,
    this.readImmediately = false,
  });

  final String endpoint;
  T Function(Map<String, dynamic>)? decode;
  T Function(Map<String, dynamic>)? fullDecode;
  final bool readImmediately;

  @override
  PageState<T> build() {
    state = const PageInitialState();
    if (readImmediately) {
      readData();
    }
    return state;
  }

  void _r(Map<String, dynamic> r) {
    if (fullDecode != null) {
      state = PageLoadedState<T>(fullDecode!(r));
    } else if (decode != null) {
      final data = PageResponseModel.fromJson(r, fromJsonT: decode!);
      if (data.data != null) {
        state = PageLoadedState<T>(data.data as T);
      } else {
        state = PageErrorState(ApiException(message: data.message));
      }
    } else {
      state = PageLoadedState<T>(CommonResponseModel.fromJson(r) as T);
    }
  }

  void _l(ApiException l) {
    state = PageErrorState(l);
  }

  Future<void> createData({required Map<String, dynamic> data}) async {
    state = const PageLoadingState();
    final res = await ref.read(apiClient).post(endpoint, data: data);
    res.fold(_l, _r);
  }

  Future<void> createFormData({required FormData data}) async {
    state = const PageLoadingState();
    final res = await ref.read(apiClient).postForm(endpoint, data: data);
    res.fold(_l, _r);
  }

  Future<void> updateFormData({
    required FormData data,
    Map<String, dynamic>? queryParameters,
  }) async {
    state = const PageLoadingState();
    final res = await ref
        .read(apiClient)
        .putForm(endpoint, data: data, queryParams: queryParameters);
    res.fold(_l, _r);
  }

  Future<void> readData({Map<String, dynamic>? queryParameters}) async {
    state = const PageLoadingState();
    final res = await ref
        .read(apiClient)
        .get(endpoint, queryParams: queryParameters);
    res.fold(_l, _r);
  }

  Future<void> updateData({
    required Map<String, dynamic> data,
    Map<String, dynamic>? queryParameters,
  }) async {
    state = const PageLoadingState();
    final res = await ref
        .read(apiClient)
        .patch(endpoint, data: data, queryParams: queryParameters);
    res.fold(_l, _r);
  }

  Future<void> deleteData({
    Map<String, dynamic>? data,
    Map<String, dynamic>? queryParameters,
  }) async {
    state = const PageLoadingState();
    final res = await ref
        .read(apiClient)
        .delete(endpoint, data: data, queryParams: queryParameters);
    res.fold(_l, _r);
  }
}
