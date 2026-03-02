import 'package:flutter/material.dart';

import '../custom_sized_boxes.dart';
import '../custom_text_widgets.dart';

class CustomRadioButtons<T> extends StatelessWidget {
  const CustomRadioButtons({
    super.key,
    required this.listValues,
    required this.onChanged,
    required this.value,
    required this.title,
    required this.itemBuilder,
    this.crossAxisCount,
  });

  final List<T> listValues;
  final ValueChanged<T?> onChanged;
  final T value;
  final String title;
  final int? crossAxisCount;

  final Widget Function(
    BuildContext context,
    T item,
    bool isSelected,
    ValueChanged<T?>? onChanged,
  )
  itemBuilder;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text14W500(title),
        const SBH5(),
        RadioGroup<T>(
          groupValue: value,
          onChanged: onChanged,
          child: GridView.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount ?? 3,
              mainAxisExtent: 30,
            ),
            padding: EdgeInsets.zero,
            itemCount: listValues.length,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              final item = listValues[index];
              final isSelected = item == value;
              return itemBuilder(context, item, isSelected, onChanged);
            },
          ),
        ),
      ],
    );
  }
}
