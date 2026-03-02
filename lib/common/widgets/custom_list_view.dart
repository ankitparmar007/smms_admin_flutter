import 'package:flutter/material.dart';

import '../theme/app_geometry.dart';

class CustomListView extends StatelessWidget {
  const CustomListView({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return ListView(
      cacheExtent: 99999,
      padding: AppEdgeInsets.a8,
      children: children,
    );
  }
}
