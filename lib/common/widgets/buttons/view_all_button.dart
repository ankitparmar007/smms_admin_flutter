import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ViewAllButton extends StatelessWidget {
  const ViewAllButton({super.key, this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 30,
      child: ElevatedButton.icon(
        onPressed: onTap,
        icon: const Icon(CupertinoIcons.chevron_right_circle),
        label: const Text('View All'),
      ),
    );
  }
}
