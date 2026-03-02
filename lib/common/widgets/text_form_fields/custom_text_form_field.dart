import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../theme/app_font_size.dart';
import '../../theme/app_theme.dart';
import '../custom_sized_boxes.dart';
import '../custom_text_widgets.dart';

class CustomTextFormField extends StatelessWidget {
  const CustomTextFormField({
    super.key,
    this.keyboardType,
    this.maxLength,
    this.hintText,
    this.onChanged,
    this.prefixIcon,
    this.inputFormatters,
    this.textCapitalization = TextCapitalization.sentences,
    this.initialValue,
    this.maxLines = 1,
    this.enableSuggestions,
    this.obscureText = false,
    this.textInputAction,
    this.suffixIcon,
    this.controller,
    this.autoValidateMode,
    this.maxHeight,
    this.enabled,
    this.textAlign = TextAlign.start,
    this.title,
    this.fillColor,
    this.cursorColor,
    this.style,
    this.autofocus = false,
    this.onTap,
    this.onFieldSubmitted,
    this.titleWidget,
    this.minLines,
    this.validator,
    this.readOnly = false,
  });

  final String? title;
  final TextInputType? keyboardType;
  final int? maxLength;
  final String? hintText;
  final ValueChanged<String>? onChanged;
  final Widget? prefixIcon;
  final List<TextInputFormatter>? inputFormatters;
  final TextCapitalization textCapitalization;
  final String? initialValue;
  final int? maxLines;
  final bool? enableSuggestions;
  final bool obscureText;
  final TextInputAction? textInputAction;
  final Widget? suffixIcon;
  final TextEditingController? controller;
  final AutovalidateMode? autoValidateMode;
  final double? maxHeight;
  final bool? enabled;
  final TextAlign textAlign;
  final Color? fillColor;
  final Color? cursorColor;
  final TextStyle? style;
  final bool autofocus;
  final VoidCallback? onTap;
  final ValueChanged<String>? onFieldSubmitted;
  final Widget? titleWidget;
  final int? minLines;
  final FormFieldValidator<String>? validator;
  final bool readOnly;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (title != null || titleWidget != null) ...[
          titleWidget ?? Text14W500(title!),
          const SBH5(),
        ],
        SizedBox(
          height: maxHeight ?? AppSize.s50,
          child: TextFormField(
            onTap: onTap,
            enabled: enabled,
            autofocus: autofocus,
            controller: controller,
            initialValue: initialValue,
            minLines: minLines,
            onFieldSubmitted: (value) => onFieldSubmitted?.call(value.trim()),
            onChanged: (value) => onChanged?.call(value.trim()),
            textCapitalization: textCapitalization,
            inputFormatters: inputFormatters,
            textInputAction: textInputAction,
            keyboardType: keyboardType,
            textAlign: textAlign,
            cursorColor: cursorColor,
            maxLength: maxLength,
            maxLines: maxLines,
            readOnly: readOnly,
            obscureText: obscureText,
            autovalidateMode: autoValidateMode,
            style: AppTheme.w500(fontSize: AppSize.s14),
            decoration: InputDecoration(
              fillColor: fillColor,
              prefixIcon: prefixIcon,
              suffixIcon: suffixIcon,
              hintText: hintText ?? 'Type Here',
              counterText: '',
            ),
          ),
        ),
      ],
    );
  }
}
