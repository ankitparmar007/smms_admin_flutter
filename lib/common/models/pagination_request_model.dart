class PaginationRequestModel {
  final int limit;
  final Map<String, dynamic>? extras;

  PaginationRequestModel({this.limit = 10, this.extras});

  Map<String, dynamic> toMap() {
    return {'limit': limit, ...?extras};
  }
}
