import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../routes/app_routes.dart';

final redirectScreenUtil = NotifierProvider<_Notifier, void>(_Notifier.new);

class _Notifier extends Notifier {
  @override
  build() {}

  GoRouter get _routerConfig => ref.read(routerConfigProvider);

  // void censusStateView() {
  //   _routerConfig.pushNamed(CensusStateView.name);
  // }
  //
  // void censusCityView(CensusStateRowModel model) {
  //   _routerConfig.pushNamed(CensusCityView.name, extra: model);
  // }
  //
  // void censusFamilyHeadByCity(CityRouteModel model) {
  //   _routerConfig.pushNamed(
  //     CensusFamilyHeadByCityView.name,
  //     queryParameters: model.toJson(),
  //   );
  // }
}
