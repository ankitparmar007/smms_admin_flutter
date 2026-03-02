import 'package:flutter/material.dart';

import '../theme/app_geometry.dart';

class CPI extends StatelessWidget {
  ///Custom Circular Progress Indicator
  const CPI({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Padding(
        padding: AppEdgeInsets.a10,
        child: CircularProgressIndicator(),
      ),
    );
  }
}
