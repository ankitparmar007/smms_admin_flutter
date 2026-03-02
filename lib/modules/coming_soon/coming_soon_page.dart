import 'package:flutter/material.dart';

import '../../common/constants/app_strings_constants.dart';
import '../../common/widgets/custom_text_widgets.dart';

class ComingSoonPage extends StatelessWidget {
  static const String path = '/coming-soon';
  static const String name = 'coming-soon';

  const ComingSoonPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.comingSoon)),
      body: const Center(child: Text16W400(AppStrings.comingSoon)),
    );
  }
}
