import 'package:dio/dio.dart';

import '../../../../common/constants/app_strings_constants.dart';

class ApiException {
  final String message;

  // final ApiError error;

  ApiException({required this.message});

  static ApiException exception({required DioException exception}) {
    if (exception.type == DioExceptionType.badResponse) {
      /// here we are checking if the status code is 4xx.
      if (exception.response!.statusCode.toString().startsWith('4')) {
        return ApiException(
          message:
              exception.response!.data['message'] ??
              AppStrings.somethingWentWrong,
        );
      }
      /// here we are checking if the status code is 5xx.
      else if (exception.response!.statusCode.toString().startsWith('5')) {
        return ApiException(message: AppStrings.serverError);
      } else {
        return ApiException(message: AppStrings.somethingWentWrong);
      }
    } else if (exception.type == DioExceptionType.receiveTimeout) {
      return ApiException(message: AppStrings.serverTookLongerToRespond);
    } else if (exception.type == DioExceptionType.connectionTimeout) {
      return ApiException(message: AppStrings.unableToConnectWithServer);
    } else if (exception.type == DioExceptionType.connectionError) {
      return ApiException(message: AppStrings.noInternetConnection);
    } else {
      if (exception.error != null) {
        if (exception.error.toString().contains(AppStrings.connectionRefused)) {
          return ApiException(message: AppStrings.unableToConnectWithServer);
        } else if (exception.error.toString().contains(
          AppStrings.connectionFailed,
        )) {
          return ApiException(message: AppStrings.noInternetConnection);
        }
      }
      return ApiException(message: AppStrings.somethingWentWrong);
    }
  }
}
