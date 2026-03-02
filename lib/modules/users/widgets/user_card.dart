import 'package:flutter/cupertino.dart';
import 'package:smms_kukma_admin/common/widgets/custom_card.dart';
import 'package:smms_kukma_admin/common/widgets/custom_text_widgets.dart';

import '../../../common/theme/app_colors.dart';
import '../../../common/theme/app_geometry.dart';
import '../../../common/widgets/images/custom_network_image.dart';
import '../models/user_response_model.dart';

class UserCard extends StatelessWidget {
  const UserCard({super.key, required this.model});

  final UserResponseModel model;

  @override
  Widget build(BuildContext context) {
    return CustomCard(
      height: 100,
      width: double.infinity,
      padding: AppEdgeInsets.a10,
      child: Row(
        children: [
          CustomNetworkImage(
            aspectRatio: 1,
            imageUrl: model.picture,
            borderRadius: AppBorderRadius.a15,
            fit: BoxFit.cover,
          ),
          Column(
            children: [
              Text16W500(model.name),
              Row(
                children: [
                  Text14W500('Verified'),
                  CupertinoSwitch(
                    value: model.isVerified,
                    activeTrackColor: AppColors.kAppColor,
                    inactiveTrackColor: AppColors.grey,
                    onChanged: (value) {
                      // setState(() {
                      //   member = member.copyWith(
                      //     donateBlood: value,
                      //   );
                      // });
                    },
                  ),
                ],
              ),
              Row(
                children: [
                  Text14W500('Add Family'),
                  CupertinoSwitch(
                    value: model.isAllowedToAddFamily,
                    activeTrackColor: AppColors.kAppColor,
                    inactiveTrackColor: AppColors.grey,
                    onChanged: (value) {
                      // setState(() {
                      //   member = member.copyWith(
                      //     donateBlood: value,
                      //   );
                      // });
                    },
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
