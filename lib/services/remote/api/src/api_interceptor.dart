import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../firebase/firebase_service.dart';

final apiInterceptor = Provider((ref) => ApiInterceptor(ref));

class ApiInterceptor extends Interceptor {
  final Ref ref;

  const ApiInterceptor(this.ref);

  @override
  void onRequest(options, handler) async {
    final token = await AuthService.getIdToken;
    // log('firebase_token $token ###');
    if (token != null) {
      Map<String, String> headers = {'Authorization': 'Bearer $token'};
      options.headers.addAll(headers);
    }

    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (err.response?.statusCode != null && err.response?.statusCode == 401 ||
        err.response?.statusCode == 403) {
      // ref.read(authProvider.notifier).deAuthenticate();
    }
    handler.next(err);
  }
}
