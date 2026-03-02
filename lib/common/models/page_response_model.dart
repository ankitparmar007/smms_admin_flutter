class PageResponseModel<T> {
  final bool status;
  final String message;
  final T? data;

  PageResponseModel({required this.status, required this.message, this.data});

  factory PageResponseModel.fromJson(
    Map<String, dynamic> json, {
    required T Function(Map<String, dynamic>) fromJsonT,
  }) {
    return PageResponseModel(
      status: json['status'],
      message: json['message'],
      data: json['data'] != null ? fromJsonT(json['data']) : null,
    );
  }

  Map<String, dynamic> toJson({
    required Map<String, dynamic> Function(T) toJsonT,
  }) {
    return {
      'status': status,
      'message': message,
      'data': data != null ? toJsonT(data as T) : null,
    };
  }
}
