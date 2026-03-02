class PaginationResponseModel<T> {
  final bool status;
  final String message;
  final PaginationDataModel data;

  PaginationResponseModel({
    required this.status,
    required this.message,
    required this.data,
  });

  factory PaginationResponseModel.fromJson(Map<String, dynamic> json) =>
      PaginationResponseModel(
        status: json['status'],
        message: json['message'],
        data: PaginationDataModel.fromJson(json['data']),
      );

  Map<String, dynamic> toJson() => {
    'status': status,
    'message': message,
    'data': data.toJson(),
  };
}

class PaginationDataModel {
  final int count;
  final List<Map<String, dynamic>> row;

  PaginationDataModel({required this.count, required this.row});

  factory PaginationDataModel.fromJson(Map<String, dynamic> json) =>
      PaginationDataModel(
        count: json['count'] ?? 0,
        row: List<Map<String, dynamic>>.from(
          json['rows'].map((x) => Map<String, dynamic>.from(x)),
        ),
      );

  Map<String, dynamic> toJson() => {
    'count': count,
    'rows': List<dynamic>.from(row.map((x) => x)),
  };
}
