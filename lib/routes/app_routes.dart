import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../common/keys/app_keys.dart';
import '../modules/auth/providers/auth_provider.dart';
import '../modules/auth/states/auth_states.dart';
import '../modules/auth/views/login_view.dart';
import '../modules/coming_soon/coming_soon_page.dart';
import '../modules/home/views/home_page_view.dart';
import '../modules/page_not_found/views/page_not_found_view.dart';
import 'transition/page_transition.dart';

final routerConfigProvider = Provider.autoDispose<GoRouter>((ref) {
  final authState = ref.watch(authProvider);
  return GoRouter(
    initialLocation: LoginView.path,
    navigatorKey: AppKeys.navigatorKey,
    routes: [
      CustomGoRoute(
        path: LoginView.path,
        name: LoginView.name,
        pageBuilder: (state) => const LoginView(),
      ),
      CustomGoRoute(
        path: ComingSoonPage.path,
        name: ComingSoonPage.name,
        pageBuilder: (state) => const ComingSoonPage(),
      ),
      CustomGoRoute(
        path: HomePageView.path,
        name: HomePageView.name,
        pageBuilder: (state) => const HomePageView(),
      ),
    ],
    errorPageBuilder: (context, state) {
      return const MaterialPage(child: PageNotFoundView());
    },
    redirect: (context, state) {
      final currentLocation = state.uri.path;
      if (authState is AuthenticatedState) {
        if (currentLocation == LoginView.path) {
          return HomePageView.path;
        }
      } else if (authState is UnauthenticatedState) {
        if (currentLocation != LoginView.path) {
          return LoginView.path;
        }
      }
      return null;
    },
  );
});

class CustomGoRoute extends GoRoute {
  CustomGoRoute({
    required super.path,
    required super.name,
    required Widget Function(GoRouterState state) pageBuilder,
    super.redirect,
    super.parentNavigatorKey,
    super.routes,
  }) : super(
         pageBuilder: (context, state) {
           return PageTransition(key: state.pageKey, child: pageBuilder(state));
         },
       );
}
