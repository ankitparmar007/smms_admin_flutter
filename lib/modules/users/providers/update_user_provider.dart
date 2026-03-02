import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smms_kukma_admin/common/models/common_response_model.dart';

import '../../../common/providers/page_provider.dart';
import '../../../common/states/page_state.dart';
import '../../../services/remote/api/src/api_endpoints.dart';

final userUpdateProvider =
    NotifierProvider<_State, PageState<CommonResponseModel>>(
      _State.new,
      isAutoDispose: true,
    );

class _State extends PageProvider<CommonResponseModel> {
  _State() : super(endpoint: ApiEndpoints.usersUpdate);
}
