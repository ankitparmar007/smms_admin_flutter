import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../extensions/size_extension.dart';
import 'app_colors.dart';
import 'app_font_size.dart';
import 'app_geometry.dart';

class AppTheme {
  static TextStyle w700({required double fontSize, Color? color}) =>
      GoogleFonts.urbanist(
        fontSize: fontSize,
        fontWeight: FontWeight.w700,
        color: color,
      );

  static TextStyle w600({required double fontSize, Color? color}) =>
      GoogleFonts.urbanist(
        fontSize: fontSize,
        fontWeight: FontWeight.w600,
        color: color,
      );

  static TextStyle w500({required double fontSize, Color? color}) =>
      GoogleFonts.urbanist(
        fontSize: fontSize,
        fontWeight: FontWeight.w500,
        color: color,
      );

  static TextStyle w400({required double fontSize, Color? color}) =>
      GoogleFonts.urbanist(
        fontSize: fontSize,
        fontWeight: FontWeight.w400,
        color: color,
      );

  static TextTheme _textTheme({required Color color}) => TextTheme(
    displayLarge: w400(fontSize: AppSize.s57, color: color),
    displayMedium: w400(fontSize: AppSize.s45, color: color),
    displaySmall: w400(fontSize: AppSize.s36, color: color),
    headlineLarge: w400(fontSize: AppSize.s32, color: color),
    headlineMedium: w400(fontSize: AppSize.s28, color: color),
    headlineSmall: w400(fontSize: AppSize.s24, color: color),
    titleLarge: w400(fontSize: AppSize.s22, color: color),
    titleMedium: w500(fontSize: AppSize.s16, color: color),
    titleSmall: w500(fontSize: AppSize.s14, color: color),
    bodyLarge: w400(fontSize: AppSize.s16, color: color),
    bodyMedium: w400(fontSize: AppSize.s14, color: color),
    bodySmall: w400(fontSize: AppSize.s12, color: color),
    labelLarge: w700(fontSize: AppSize.s14, color: color),
    labelMedium: w500(fontSize: AppSize.s12, color: color),
    labelSmall: w500(fontSize: AppSize.s11, color: color),
  );

  static TabBarThemeData _tabBarTheme({required Color color}) =>
      TabBarThemeData(
        indicator: BoxDecoration(
          color: color,
          borderRadius: AppBorderRadius.a20,
        ),
        splashBorderRadius:AppBorderRadius.a20 ,
        indicatorSize: TabBarIndicatorSize.tab,
        dividerHeight: 0,
        labelStyle: w600(fontSize: AppSize.s14, color: AppColors.white),
        unselectedLabelStyle: w600(
          fontSize: AppSize.s14,
          color: AppColors.kAppColor,
        ),
      );

  static CardThemeData _cardTheme() => const CardThemeData(
    elevation: 3,
    margin: EdgeInsets.zero,
    shadowColor: AppColors.kAppColor100,
    shape: RoundedRectangleBorder(borderRadius: AppBorderRadius.a10),
  );

  static TooltipThemeData _toolTipTheme({required Color color}) =>
      TooltipThemeData(
        textStyle: w500(fontSize: 16, color: color),
        triggerMode: TooltipTriggerMode.tap,
        margin: AppEdgeInsets.a20,
        padding: AppEdgeInsets.a10,
      );

  static AppBarTheme _appBarTheme() => AppBarTheme(
    elevation: 0,
    centerTitle: true,
    backgroundColor: AppColors.kAppColor,
    iconTheme: IconThemeData(size: 22.sp, color: Colors.white),
    titleTextStyle: GoogleFonts.poppins(
      fontSize: 18.sp,
      fontWeight: FontWeight.w500,
      color: Colors.white,
    ),
  );

  static ListTileThemeData _listTileTheme() => const ListTileThemeData(
    dense: true,
    contentPadding: EdgeInsets.zero,
    visualDensity: VisualDensity(horizontal: -4, vertical: -4),
  );

  static InputBorder _outlineInputBorder({required Color borderColor}) =>
      OutlineInputBorder(
        borderRadius: AppBorderRadius.a15,
        borderSide: BorderSide(color: borderColor),
      );

  static InputDecorationTheme _inputDecorationTheme({
    required Color fillColor,
    required Color borderColor,
  }) {
    return InputDecorationTheme(
      filled: true,
      fillColor: fillColor,
      labelStyle: w400(fontSize: AppSize.s16, color: borderColor),
      hintStyle: w600(fontSize: AppSize.s14, color: AppColors.grey),
      contentPadding: AppEdgeInsets.a10,
      focusedBorder: _outlineInputBorder(borderColor: borderColor),
      disabledBorder: _outlineInputBorder(borderColor: AppColors.lightGrey),
      enabledBorder: _outlineInputBorder(borderColor: borderColor),
      errorBorder: _outlineInputBorder(borderColor: AppColors.red),
      focusedErrorBorder: _outlineInputBorder(borderColor: AppColors.red),
    );
  }

  static TextSelectionThemeData _textSelectionThemeData() =>
      const TextSelectionThemeData(cursorColor: AppColors.black);

  static IconThemeData _iconThemeData({required Color color}) =>
      IconThemeData(size: 22.sp, color: color);

  static ExpansionTileThemeData _expansionTileThemeData() =>
      const ExpansionTileThemeData(
        collapsedShape: RoundedRectangleBorder(
          borderRadius: AppBorderRadius.a20,
        ),
        shape: RoundedRectangleBorder(borderRadius: AppBorderRadius.a20),
        iconColor: AppColors.black,
        backgroundColor: AppColors.white,
        collapsedBackgroundColor: AppColors.white,
        expansionAnimationStyle: AnimationStyle(duration: Durations.medium4),
        tilePadding: AppEdgeInsets.v5h10,
      );

  static ElevatedButtonThemeData _elevatedButtonThemeData() =>
      ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.kAppColor,
          shape: const RoundedRectangleBorder(
            borderRadius: AppBorderRadius.a10,
          ),
          foregroundColor: AppColors.white,
          textStyle: w600(fontSize: AppSize.s16, color: AppColors.white),
        ),
      );

  static FloatingActionButtonThemeData _floatingActionButtonThemeData() =>
      const FloatingActionButtonThemeData(
        backgroundColor: AppColors.kAppColor,
        foregroundColor: AppColors.white,
        elevation: 2,
      );

  static TextButtonThemeData _textButtonThemeData() => TextButtonThemeData(
    style: TextButton.styleFrom(
      padding: EdgeInsets.zero,
      foregroundColor: AppColors.black,
      textStyle: w600(fontSize: AppSize.s14),
    ),
  );

  static SliderThemeData _sliderThemeData() => SliderThemeData(
    activeTrackColor: AppColors.kAppColor,
    inactiveTrackColor: AppColors.lightGrey,
    thumbColor: AppColors.kAppColor,
    overlayColor: AppColors.kAppColor.withValues(alpha: 0.2),
    overlayShape: SliderComponentShape.noThumb,
  );

  static BadgeThemeData _badgeThemeData({required Color backgroundColor}) =>
      BadgeThemeData(
        textStyle: w500(fontSize: AppSize.s10),
        backgroundColor: backgroundColor,
      );

  static RadioThemeData _radioThemeData() => const RadioThemeData(
    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
    visualDensity: VisualDensity(horizontal: -4, vertical: -4),
    fillColor: WidgetStatePropertyAll(AppColors.kAppColor),
  );

  /// Light Theme
  static ThemeData get lightTheme => ThemeData(
    appBarTheme: _appBarTheme(),
    badgeTheme: _badgeThemeData(backgroundColor: AppColors.kAppColor),
    cardTheme: _cardTheme(),
    colorScheme: const ColorScheme.light(primary: AppColors.lightBlue),
    dividerColor: AppColors.lightGrey,
    elevatedButtonTheme: _elevatedButtonThemeData(),
    expansionTileTheme: _expansionTileThemeData(),
    floatingActionButtonTheme: _floatingActionButtonThemeData(),
    iconTheme: _iconThemeData(color: AppColors.white),
    iconButtonTheme: IconButtonThemeData(
      style: IconButton.styleFrom(
        padding: EdgeInsets.zero,
        visualDensity: const VisualDensity(horizontal: -4, vertical: -4),
        iconSize: AppSize.s24,
        tapTargetSize: MaterialTapTargetSize.padded,
      ),
    ),
    inputDecorationTheme: _inputDecorationTheme(
      fillColor: AppColors.white,
      borderColor: AppColors.kAppColor,
    ),
    listTileTheme: _listTileTheme(),
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: AppColors.kAppColor,
      year2023: false,
    ),
    radioTheme: _radioThemeData(),
    scaffoldBackgroundColor: AppColors.lightOrange,
    sliderTheme: _sliderThemeData(),
    tabBarTheme: _tabBarTheme(color: AppColors.kAppColor),
    textButtonTheme: _textButtonThemeData(),
    textSelectionTheme: _textSelectionThemeData(),
    buttonTheme: const ButtonThemeData(textTheme: ButtonTextTheme.primary),
    textTheme: _textTheme(color: AppColors.kAppColor),
    tooltipTheme: _toolTipTheme(color: AppColors.white),
  );
}
