import 'package:flutter/material.dart';

import '../extensions/size_extension.dart';

class AltImageContainer extends StatelessWidget {
  const AltImageContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: Colors.grey.shade200),
      child: Center(
        child: Icon(
          Icons.image_rounded,
          size: 30.sp,
          color: Colors.grey.shade500,
        ),
      ),
    );
  }
}
