import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../common/constants/app_data_contansts.dart';
import '../../../common/extensions/context_extension.dart';
import '../../../common/theme/app_colors.dart';
import '../../../common/theme/app_font_size.dart';
import '../../../common/theme/app_geometry.dart';
import '../../../common/widgets/custom_card.dart';
import '../../../common/widgets/custom_text_widgets.dart';
import '../../../common/widgets/images/custom_network_image.dart';
import '../models/census_family_member_response_model.dart';

class CensusMemberCard extends ConsumerWidget {
  const CensusMemberCard({super.key, required this.member});

  final CensusFamilyMemberModel member;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return InkWell(
      onTap: () {
        // CustomBottomSheet.showCustomSheet(
        //   builder: (context) => CensusFamilyMemberDetailsSheet(
        //     member: CensusFamilyMemberRouteModel(
        //       headId: member.id,
        //       name: member.firstname,
        //       imageUrl: member.imageUrl,
        //     ),
        //   ),
        // );
      },
      child: ConstrainedBox(
        constraints: BoxConstraints(minHeight: AppSize.s110),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            CustomCard(
              padding: AppEdgeInsets.v10h20,
              width: context.width,
              margin: EdgeInsets.only(left: AppSize.s100, top: AppSize.s10),
              child: Column(
                crossAxisAlignment: .start,
                spacing: AppSize.s5,
                children: [
                  Text14W500(
                    member.relationWithFamilyHeadId.label,
                    maxLines: 1,
                    color: AppColors.greyTextColor,
                  ),
                  Text16W500(
                    '${member.firstname} ${member.middlename}',
                    maxLines: 1,
                  ),
                  Text14W500(
                    getAgeWithGender(
                      date: member.birthdate,
                      gender: member.gender,
                    ),
                    maxLines: 1,
                    color: AppColors.greyTextColor,
                  ),
                ],
              ),
            ),

            Positioned(
              left: 0,
              top: 0,
              bottom: 0,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: AppBorderRadius.a15,
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.black.withValues(alpha: 0.2),
                      blurRadius: 10,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Hero(
                  tag: member.imageUrl,
                  child: CustomNetworkImage(
                    imageUrl: member.imageUrl,
                    borderRadius: AppBorderRadius.a15,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
