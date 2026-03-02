class CommonResponseModel {
  CommonResponseModel({required this.status, required this.message});

  bool status;
  String message;

  factory CommonResponseModel.fromJson(Map<String, dynamic> json) =>
      CommonResponseModel(status: json['status'], message: json['message']);

  Map<String, dynamic> toJson() => {'status': status, 'message': message};
}
