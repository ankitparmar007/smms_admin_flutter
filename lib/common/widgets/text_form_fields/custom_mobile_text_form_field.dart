import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../extensions/size_extension.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_font_size.dart';
import '../../theme/app_geometry.dart';
import '../../theme/app_theme.dart';
import 'custom_text_form_field.dart';

class CustomMobileNumber extends StatelessWidget {
  const CustomMobileNumber({
    super.key,
    this.onChanged,
    required this.title,
    this.onCountryCodeChanged,
    required this.initialCountryCode,
    this.initialValue,
    required this.enabled,
  });

  final FormFieldSetter<String>? onChanged;

  final String title;
  final ValueChanged<CountryCode>? onCountryCodeChanged;
  final String initialCountryCode;
  final String? initialValue;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return CustomTextFormField(
      initialValue: initialValue,
      onChanged: onChanged,
      title: title,
      hintText: 'Mobile Number',
      enabled: enabled,
      keyboardType: TextInputType.number,
      maxLength: 10,
      inputFormatters: <TextInputFormatter>[
        FilteringTextInputFormatter.allow(RegExp('[0-9]')),
      ],
      validator: (data) {
        if (data!.trim().isEmpty) {
          return '$title is required';
        } else if (data.trim().length < 10) {
          return '$title length should be 10';
        } else {
          return null;
        }
      },
      prefixIcon: UnconstrainedBox(
        child: Row(
          children: [
            CountryCodePicker(
              onChanged: onCountryCodeChanged,
              flagWidth: 18,
              showFlag: true,
              pickerStyle: PickerStyle.bottomSheet,
              initialSelection: initialCountryCode,
              favorite: [initialCountryCode],
              dialogTextStyle: GoogleFonts.urbanist(
                fontSize: 16,
                color: Colors.black,
              ),
              showCountryOnly: false,
              showOnlyCountryWhenClosed: false,
              closeIcon: const Icon(Icons.close),
              margin: AppEdgeInsets.a5,
              padding: EdgeInsets.zero,
              searchStyle: GoogleFonts.urbanist(
                fontSize: 16,
                color: Colors.black,
              ),
              searchDecoration: const InputDecoration(
                hintText: '+91',
                hintStyle: TextStyle(color: Colors.grey, fontSize: 16),
                focusedBorder: OutlineInputBorder(
                  borderRadius: AppBorderRadius.a10,
                  borderSide: BorderSide(color: Colors.black),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: AppBorderRadius.a10,
                  borderSide: BorderSide(color: Colors.black),
                ),
                border: OutlineInputBorder(
                  borderRadius: AppBorderRadius.a10,
                  borderSide: BorderSide(color: Colors.black),
                ),
                prefixIcon: Icon(Icons.search, color: Colors.black),
              ),
              backgroundColor: Colors.transparent,
              textStyle: AppTheme.w600(
                fontSize: AppSize.s14,
                color: AppColors.kAppColor,
              ),
              boxDecoration: BoxDecoration(
                color: Colors.white,
                borderRadius: AppBorderRadius.a10,
                border: Border.all(color: Colors.black),
              ),
              barrierColor: Colors.grey.withValues(alpha: 0.5),
            ),
            Container(width: 1.sp, height: 50, color: AppColors.kAppColor),
          ],
        ),
      ),
    );
  }
}
