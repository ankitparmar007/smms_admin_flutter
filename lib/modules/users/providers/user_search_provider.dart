import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../common/providers/pagination_provider.dart';
import '../../../common/states/pagination_state.dart';
import '../../../services/remote/api/api.dart';
import '../models/user_response_model.dart';

final userSearchProvider =
    NotifierProvider<_State, PaginationState<UserResponseModel>>(
      _State.new,
      isAutoDispose: true,
    );

class _State extends PaginationProvider<UserResponseModel> {
  _State()
    : super(
        endpoint: ApiEndpoints.usersSearch,
        decode: UserResponseModel.fromJson,
        readImmediately: true,
      );

  void verifyUser(int index){
    
  }
}
