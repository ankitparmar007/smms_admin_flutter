class SearchUserRequestModel {
  final String query;
  final bool isVerified;

  SearchUserRequestModel({required this.query, required this.isVerified});

  factory SearchUserRequestModel.fromJson(Map<String, dynamic> json) {
    return SearchUserRequestModel(
      query: json['query'],
      isVerified: json['isVerified'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'query': query, 'isVerified': isVerified};
  }
}
