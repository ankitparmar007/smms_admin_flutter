import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../../../common/constants/app_strings_constants.dart';
import '../../../common/constants/image_path_constants.dart';
import '../../../common/extensions/context_extension.dart';
import '../../../common/theme/app_colors.dart';
import '../../../common/utils/platform.dart';
import '../../../common/utils/snack_bars/custom_snack_bar.dart';
import '../../../common/widgets/custom_text_widgets.dart';
import '../../../common/widgets/images/custom_asset_image.dart';
import '../../../services/remote/firebase/firebase_service.dart';
import '../widgets/google_sign_in_button_stub.dart'
    if (dart.library.html) '../widgets/google_sign_in_button_web.dart';

class LoginView extends StatefulWidget {
  static const String path = '/login';
  static const String name = 'login';

  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  bool isReady = false;
  @override
  void initState() {
    super.initState();
    if (CurrentPlatform.type == PlatFormType.web) {
      _initialize();
    }
  }

  /// For web only
  Future<void> _initialize() async {
    await AuthService.googleSignIn
        .initialize(
          clientId:
              '247196743392-0fqvtbplq20u6qio598jhorg8n13biql.apps.googleusercontent.com',
        )
        .then((_) {
          AuthService.googleSignIn.authenticationEvents
              .listen((GoogleSignInAuthenticationEvent data) {
                AuthService.signIn();
              })
              .onError((error) {
                Snack.error(error.toString());
              });
        });

    setState(() {
      isReady = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.kAppBackgroundColor,
      body: Stack(
        children: [
          CustomAssetImage(
            imagePath: PNGImages.kLoginPageBackground,
            width: context.width,
            fit: BoxFit.cover,
          ),
          const Positioned(
            bottom: 200,
            left: 0,
            right: 0,
            child: Text16W500(
              AppStrings.welcomeTo,
              textAlign: TextAlign.center,
              color: AppColors.kAppColor,
            ),
          ),
          const Positioned(
            bottom: 160,
            left: 0,
            right: 0,
            child: Text16W500(
              AppStrings.parmarParivar,
              color: Colors.white,
              textAlign: TextAlign.center,
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: SizedBox(
                width: context.width,
                height: 70,
                child: Builder(
                  builder: (context) {
                    if (CurrentPlatform.type == PlatFormType.web && !isReady) {
                      return const SizedBox.shrink();
                    }
                    if (CurrentPlatform.type == PlatFormType.web && isReady) {
                      return buildGoogleWebButton(context);
                    } else {
                      return ElevatedButton.icon(
                        onPressed: () {
                          AuthService.signIn();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                        ),
                        icon: Image.asset(PNGImages.kGoogleLogo, height: 60),
                        label: const Text14W500(
                          AppStrings.signInWithGoogle,
                          color: AppColors.grey,
                        ),
                      );
                    }
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
