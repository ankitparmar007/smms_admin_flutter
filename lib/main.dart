import 'dart:ui';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'common/keys/app_keys.dart';
import 'common/theme/app_theme.dart';
import 'common/widgets/custom_screenutil.dart';
import 'firebase_options.dart';
import 'routes/app_routes.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  GoRouter.optionURLReflectsImperativeAPIs = true;
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(const ProviderScope(child: MyApp()));

  // Initialize notifications after UI starts
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final routerConfig = ref.watch(routerConfigProvider);
    return CustomScreenUtil(
      builder: (context) => MaterialApp.router(
        debugShowCheckedModeBanner: false,
        title: 'SMMS Admin',
        theme: AppTheme.lightTheme,
        scaffoldMessengerKey: AppKeys.scaffoldMessengerKey,
        themeMode: ThemeMode.light,
        routeInformationParser: routerConfig.routeInformationParser,
        routerDelegate: routerConfig.routerDelegate,
        routeInformationProvider: routerConfig.routeInformationProvider,
        builder: (context, widget) {
          return ScrollConfiguration(
            behavior: const ScrollBehaviorModified(),
            child: SafeArea(top: false, bottom: true, child: widget!),
          );
        },
      ),
    );
  }
}

class ScrollBehaviorModified extends ScrollBehavior {
  const ScrollBehaviorModified();
  @override
  Set<PointerDeviceKind> get dragDevices => {
    PointerDeviceKind.touch,
    PointerDeviceKind.mouse,
  };
  @override
  ScrollPhysics getScrollPhysics(BuildContext context) {
    return const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics());
  }
}
