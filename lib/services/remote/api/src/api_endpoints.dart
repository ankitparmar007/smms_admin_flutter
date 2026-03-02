class ApiEndpoints {
  static const String server = 'https://api.momaymatajisthanakkukma.in/v1';

  /// Blood Group

  static const String bloodDonorsTotalCount = '/blood-donors/total/count';
  static const String readDonorsByBloodGroupName = '/blood-donors/donors';

  /// Family
  static const String familyMembersList = '/family-members/list';
  static const String createFamilyMember = '/family-members/create';
  static const String updateFamilyMember = '/family-members/update';
  static const String deleteFamilyMember = '/family-members/delete';
  static const String familyMemberDetails = '/family-members/details';

  static const String events = '/events/list';

  /// History
  static const String historyList = '/history/list';

  /// Rituals
  static const String ritualsList = '/rituals/list';

  /// Samiti
  static const String communityList = '/community/list';

  /// Team
  static const String teamList = '/team/list';

  /// App Update
  static const String appUpdate = '/app/update';

  /// User details
  static const String userDetails = '/users/details';

  /// Address cities
  static const String addressCities = '/address/cities';

  /// Census
  static const String _census = '/census';
  static const String censusTotalCount = '$_census/total/count';
  static const String censusStateWiseCount = '$_census/statewise/count';
  static const String censusDistrictWiseCount = '$_census/districtwise/count';
  static const String familyHeadsByDistrict =
      '$_census/districtwise/family_heads';
  static const String familyMembersByHeadId = '$_census/family_members';
  static const String familyMemberDetailsById =
      '$_census/family_member/details';
  static const String familyMemberSearch = '$_census/family_member/search';

  /// Gallery

  static const String galleryImages = '/gallery/images';
  static const String galleryList = '/gallery/all';

  /// Family Tree
  static const String _familyTree = '/family-tree';
  static const String familyTree = '$_familyTree/tree';
  static const String familyTreeSons = '$_familyTree/sons';
  static const String familyTreeParent = '$_familyTree/parent';

  /// FCM
  static const String fcmToken = '/users/fcm_token';

  /// Help
  static const String help = '/help/list';
}
