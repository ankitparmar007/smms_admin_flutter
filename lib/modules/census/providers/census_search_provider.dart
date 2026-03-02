// import 'package:flutter_riverpod/flutter_riverpod.dart';
//
// import '../../../common/providers/pagination_provider.dart';
// import '../../../common/states/pagination_state.dart';
// import '../../../services/remote/api/api.dart';
// import '../models/census_family_member_response_model.dart';
//
// final censusSearchProvider =
//     NotifierProvider<_State, PaginationState<CensusFamilyMemberModel>>(
//       _State.new,
//       isAutoDispose: true,
//     );
//
// class _State extends PaginationProvider<CensusFamilyMemberModel> {
//   _State()
//     : super(
//         endpoint: ApiEndpoints.familyMemberSearch,
//         decode: CensusFamilyMemberModel.fromJson,
//       );
//
//   @override
//   PaginationState<CensusFamilyMemberModel> build({
//     bool readImmediately = false,
//   }) {
//     state = const PaginationInitialState();
//     return state;
//   }
//
//   void search(String query) {
//     readFirstPage(queryParameters: {'query': query});
//   }
// }
