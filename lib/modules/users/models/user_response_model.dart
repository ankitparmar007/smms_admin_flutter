class UserResponseModel {
  final String id;
  final String email;
  final bool isAllowedToAddFamily;
  final bool isVerified;
  final String name;
  final String picture;

  UserResponseModel({
    required this.id,
    required this.email,
    required this.isAllowedToAddFamily,
    required this.isVerified,
    required this.name,
    required this.picture,
  });

  factory UserResponseModel.fromJson(Map<String, dynamic> json) {
    return UserResponseModel(
      id: json['id'],
      email: json['email'],
      isAllowedToAddFamily: json['isAllowedToAddFamily'],
      isVerified: json['isVerified'],
      name: json['name'],
      picture: json['picture'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'isAllowedToAddFamily': isAllowedToAddFamily,
      'isVerified': isVerified,
      'name': name,
      'picture': picture,
    };
  }
}
