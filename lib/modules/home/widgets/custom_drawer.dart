import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../common/constants/app_strings_constants.dart';
import '../../../common/constants/image_path_constants.dart';
import '../../../common/theme/app_colors.dart';
import '../../../common/theme/app_font_size.dart';
import '../../../common/theme/app_geometry.dart';
import '../../../common/utils/bottom_sheet/custom_bottom_sheet.dart';
import '../../../common/widgets/custom_body_with_background.dart';
import '../../../common/widgets/custom_sized_boxes.dart';
import '../../../common/widgets/custom_text_widgets.dart';
import '../../../common/widgets/images/custom_svg_image.dart';
import '../../../services/remote/firebase/firebase_service.dart';
import '../../auth/providers/auth_provider.dart';

class CustomDrawer extends ConsumerWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Drawer(
      child: CustomBodyWithBackground(
        child: Column(
          children: [
            Container(
              height: AppSize.s200,
              width: double.infinity,
              decoration: const BoxDecoration(
                color: AppColors.kAppColor,
                borderRadius: AppBorderRadius.b20,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SBH30(),
                  Container(
                    padding: AppEdgeInsets.a5,
                    decoration: const BoxDecoration(
                      color: AppColors.kAppColor100,
                      shape: BoxShape.circle,
                    ),
                    child: ClipOval(
                      child: CachedNetworkImage(
                        width: 100,
                        height: 100,
                        fit: BoxFit.cover,
                        imageUrl: ref.read(authProvider.notifier).getUserPhoto,
                        errorWidget: (context, url, error) =>
                            const CircleAvatar(
                              backgroundColor: AppColors.kAppColor100,
                            ),
                      ),
                    ),
                  ),
                  const SBH10(),
                  Text12W500(
                    ref.read(authProvider.notifier).getUserEmail,
                    color: AppColors.white,
                  ),
                ],
              ),
            ),

            const SBH10(),
            Expanded(
              child: ListView(
                physics: const BouncingScrollPhysics(),
                padding: AppEdgeInsets.h10,
                children: [
                  CustomListTile(
                    iconPath: SVGImages.logoutIcon,
                    onTap: () {
                      CustomBottomSheet.showConfirmSheet(
                        title: AppStrings.logout,
                        iconPath: SVGImages.logoutIcon,
                        confirmBtnBgColor: AppColors.red,
                        message: AppStrings.logoutConfirmation,
                        onConfirm: () async {
                          await AuthService.signOut();
                          CustomBottomSheet.closeSheet();
                        },
                      );
                    },
                    title: AppStrings.logout,
                  ),

                ],
              ),
            ),
            const Text16W500(
              '${AppStrings.version} ${AppStrings.appVersionName}',
              textAlign: TextAlign.center,
            ),
            const SBH20(),
          ],
        ),
      ),
    );
  }
}

class CustomListTile extends StatelessWidget {
  const CustomListTile({
    super.key,
    required this.onTap,
    required this.title,
    required this.iconPath,
  });

  final GestureTapCallback? onTap;
  final String title;
  final String iconPath;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text16W500(title),
      leading: CustomSvgImage(imagePath: iconPath, isNetworkImage: true),
      onTap: onTap,
    );
  }
}
