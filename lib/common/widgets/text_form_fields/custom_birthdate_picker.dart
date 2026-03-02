import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../constants/app_data_contansts.dart';
import '../../extensions/context_extension.dart';
import '../../keys/app_keys.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_font_size.dart';
import '../../utils/dialogs/custom_dialog.dart';
import '../buttons/custom_filled_button.dart';
import '../custom_text_widgets.dart';

class CustomBirthdatePicker extends StatelessWidget {
  const CustomBirthdatePicker({
    super.key,
    required this.title,
    required this.selectedDate,
    this.onSubmit,
    required this.enabled,
  });

  final String title;
  final String selectedDate;

  final Function(Object?)? onSubmit;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      spacing: AppSize.s5,
      children: [
        Padding(
          padding: const EdgeInsets.all(4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text14W500(title),
              Text14W500(
                selectedDate == '' ? 'Not Set' : getDate(date: selectedDate),
              ),
            ],
          ),
        ),
        CustomFilledButton(
          title: selectedDate == '' ? 'Select date' : 'Change Birthdate',
          width: context.width,
          onPressed: enabled
              ? () {
                  showDialog(
                    context: AppKeys.navigatorKey.currentContext!,
                    builder: (context) {
                      return Dialog(
                        child: SizedBox.square(
                          dimension: 350,
                          child: Padding(
                            padding: const EdgeInsets.all(4),
                            child: SfDateRangePicker(
                              view: DateRangePickerView.decade,

                              // Limits
                              maxDate: DateTime.now(),

                              // Selection
                              selectionMode:
                                  DateRangePickerSelectionMode.single,
                              selectionColor: AppColors.kAppColor,
                              selectionTextStyle: const TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),

                              todayHighlightColor: AppColors.kAppColor,

                              headerStyle: const DateRangePickerHeaderStyle(
                                textAlign: TextAlign.center,
                                backgroundColor: AppColors.transparent,
                                textStyle: TextStyle(
                                  color: AppColors.kAppColor,
                                  fontSize: 20,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              backgroundColor: AppColors.transparent,
                              yearCellStyle: const DateRangePickerYearCellStyle(
                                textStyle: TextStyle(
                                  color: Colors.black,
                                  fontSize: 14,
                                ),
                                todayTextStyle: TextStyle(
                                  color: AppColors.kAppColor,
                                  fontWeight: FontWeight.bold,
                                ),
                                disabledDatesTextStyle: TextStyle(
                                  color: Colors.grey,
                                ),
                              ),

                              monthCellStyle:
                                  const DateRangePickerMonthCellStyle(
                                    textStyle: TextStyle(color: Colors.black),
                                    todayTextStyle: TextStyle(
                                      color: AppColors.kAppColor,
                                      fontWeight: FontWeight.bold,
                                    ),
                                    disabledDatesTextStyle: TextStyle(
                                      color: Colors.grey,
                                    ),
                                  ),

                              showActionButtons: true,
                              confirmText: 'OK',
                              cancelText: 'CANCEL',

                              onSubmit: onSubmit,
                              onCancel: () {
                                CustomDialog.closeDialog();
                              },
                            ),
                          ),
                        ),
                      );
                    },
                  );
                }
              : null,
        ),
      ],
    );
  }
}
