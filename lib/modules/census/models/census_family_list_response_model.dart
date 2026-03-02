import '../enums/family_enum.dart';

class CensusFamilyMemberModel {
  final String id;
  final String imageUrl;
  final String firstname;
  final String middlename;
  final String gender;
  final FamilyRelationEnum relationWithFamilyHeadId;
  final String birthdate;

  CensusFamilyMemberModel({
    required this.id,
    required this.imageUrl,
    required this.firstname,
    required this.middlename,
    required this.gender,
    required this.relationWithFamilyHeadId,
    required this.birthdate,
  });

  factory CensusFamilyMemberModel.fromJson(Map<String, dynamic> json) {
    return CensusFamilyMemberModel(
      id: json['id'] ?? '',
      imageUrl: json['imageUrl'] ?? '',
      firstname: json['firstname'] ?? '',
      middlename: json['middlename'] ?? '',
      gender: json['gender'] ?? '',
      relationWithFamilyHeadId: FamilyRelationEnum.fromId(
        json['relationWithFamilyHeadId'],
      ),
      birthdate: json['birthdate'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'imageUrl': imageUrl,
      'firstname': firstname,
      'middlename': middlename,
      'gender': gender,
      'relationWithFamilyHeadId': relationWithFamilyHeadId.id,
      'birthdate': birthdate,
    };
  }
}
