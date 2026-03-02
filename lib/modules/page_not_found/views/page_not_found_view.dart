import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../common/constants/app_strings_constants.dart';
import '../../../common/widgets/custom_sized_boxes.dart';
import '../../../common/widgets/custom_text_widgets.dart';

class PageNotFoundView extends ConsumerWidget {
  const PageNotFoundView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return const Scaffold(
      body: SizedBox.expand(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextCg26W700(AppStrings.pageNotFound),
            SBH20(),
            // CustomFilledButton(
            //   text: AppStrings.backToHome,
            //   onTap: () {},
            // ),
          ],
        ),
      ),
    );
  }
}
