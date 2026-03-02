import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../extensions/context_extension.dart';
import '../extensions/size_extension.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';

///pre define font weight
const _bold = FontWeight.w700;

// const _medium = FontWeight.w500;

// const _light = FontWeight.w300;
// const _extraLight = FontWeight.w200;

class TextCg26W700 extends StatelessWidget {
  ///Cormorant Garamond Size: 26, Weight: 700[_bold], Default Color: Black
  const TextCg26W700(this.text, {super.key, this.color});

  final String text;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: GoogleFonts.cormorantGaramond(
        fontSize: 26.sp,
        fontWeight: _bold,
        color: color ?? Colors.black,
      ),
    );
  }
}

class TextCg22W700 extends StatelessWidget {
  ///Cormorant Garamond Size: 22, Weight: 700[_medium], Default Color: Black
  const TextCg22W700(this.text, {super.key, this.color});

  final String text;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: GoogleFonts.cormorantGaramond(
        fontSize: 22.sp,
        fontWeight: _bold,
        color: color ?? Colors.black,
      ),
    );
  }
}

// displayLarge: w400(fontSize: AppSize.s57)
class Text57W400 extends StatelessWidget {
  const Text57W400(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.maxLines,
  });

  final String text;
  final Color? color;
  final TextAlign? textAlign;
  final int? maxLines;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      maxLines: maxLines,
      style: context.textTheme.displayLarge!.copyWith(color: color),
    );
  }
}

// displayMedium: w400(fontSize: AppSize.s45)
class Text45W400 extends StatelessWidget {
  const Text45W400(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.maxLines,
  });

  final String text;
  final Color? color;
  final TextAlign? textAlign;
  final int? maxLines;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      maxLines: maxLines,
      style: context.textTheme.displayMedium!.copyWith(color: color),
    );
  }
}

// displaySmall: w400(fontSize: AppSize.s36)
class Text36W400 extends StatelessWidget {
  const Text36W400(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.maxLines,
  });

  final String text;
  final Color? color;
  final TextAlign? textAlign;
  final int? maxLines;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      maxLines: maxLines,
      style: context.textTheme.displaySmall!.copyWith(color: color),
    );
  }
}

// headlineLarge: w400(fontSize: AppSize.s32)
class Text32W400 extends StatelessWidget {
  const Text32W400(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.maxLines,
  });

  final String text;
  final Color? color;
  final TextAlign? textAlign;
  final int? maxLines;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      maxLines: maxLines,
      style: context.textTheme.headlineLarge!.copyWith(color: color),
    );
  }
}

// headlineMedium: w400(fontSize: AppSize.s28)
class Text28W400 extends StatelessWidget {
  const Text28W400(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.maxLines,
  });

  final String text;
  final Color? color;
  final TextAlign? textAlign;
  final int? maxLines;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      maxLines: maxLines,
      style: context.textTheme.headlineMedium!.copyWith(color: color),
    );
  }
}

// headlineSmall: w400(fontSize: AppSize.s24)
class Text24W400 extends StatelessWidget {
  const Text24W400(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.maxLines,
  });

  final String text;
  final Color? color;
  final TextAlign? textAlign;
  final int? maxLines;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      maxLines: maxLines,
      style: context.textTheme.headlineSmall!.copyWith(color: color),
    );
  }
}

// titleLarge: w400(fontSize: AppSize.s22)
class Text22W400 extends StatelessWidget {
  const Text22W400(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.maxLines,
  });

  final String text;
  final Color? color;
  final TextAlign? textAlign;
  final int? maxLines;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      maxLines: maxLines,
      style: context.textTheme.titleLarge!.copyWith(color: color),
    );
  }
}

// titleMedium: w500(fontSize: AppSize.s16) - already exists as Text16W500 in main code
class Text16W500 extends StatelessWidget {
  const Text16W500(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.maxLines,
  });

  final String text;
  final Color? color;
  final TextAlign? textAlign;
  final int? maxLines;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      maxLines: maxLines,
      style: context.textTheme.titleMedium!.copyWith(color: color),
      overflow: TextOverflow.ellipsis,
    );
  }
}

// titleSmall: w500(fontSize: AppSize.s14)
class Text14W500 extends StatelessWidget {
  const Text14W500(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.maxLines,
  });

  final String text;
  final Color? color;
  final TextAlign? textAlign;
  final int? maxLines;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: TextOverflow.ellipsis,
      style: context.textTheme.titleSmall!.copyWith(color: color),
    );
  }
}

// bodyLarge: w400(fontSize: AppSize.s16)
class Text16W400 extends StatelessWidget {
  const Text16W400(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.maxLines,
  });

  final String text;
  final Color? color;
  final TextAlign? textAlign;
  final int? maxLines;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      maxLines: maxLines,
      style: context.textTheme.bodyLarge!.copyWith(color: color),
    );
  }
}

// bodyMedium: w400(fontSize: AppSize.s14)
class Text14W400 extends StatelessWidget {
  const Text14W400(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.maxLines,
  });

  final String text;
  final Color? color;
  final TextAlign? textAlign;
  final int? maxLines;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      maxLines: maxLines,
      style: context.textTheme.bodyMedium!.copyWith(color: color),
    );
  }
}

// labelLarge: w700(fontSize: AppSize.s14)
class Text14W700 extends StatelessWidget {
  const Text14W700(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.maxLines,
  });

  final String text;
  final Color? color;
  final TextAlign? textAlign;
  final int? maxLines;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      maxLines: maxLines,
      style: context.textTheme.labelLarge!.copyWith(color: color),
    );
  }
}

class Text12W400 extends StatelessWidget {
  ///pins Size: 12, Weight: 400 [_regular], Default Color Black
  const Text12W400(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.maxLines,
  });

  final String text;
  final Color? color;
  final TextAlign? textAlign;
  final int? maxLines;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: maxLines != null ? TextOverflow.ellipsis : null,
      style: context.textTheme.bodySmall!.copyWith(color: color),
    );
  }
}

class Text12W600 extends StatelessWidget {
  ///pins Size: 12, Weight: 400 [_regular], Default Color Black
  const Text12W600(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.maxLines,
  });

  final String text;
  final Color? color;
  final TextAlign? textAlign;
  final int? maxLines;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      maxLines: maxLines,
      style: AppTheme.w600(
        fontSize: 12.sp,
        color: color ?? AppColors.kAppColor,
      ),
    );
  }
}

// labelMedium: w500(fontSize: AppSize.s12)
class Text12W500 extends StatelessWidget {
  const Text12W500(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.maxLines,
  });

  final String text;
  final Color? color;
  final TextAlign? textAlign;
  final int? maxLines;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      maxLines: maxLines,
      style: context.textTheme.labelMedium!.copyWith(color: color),
    );
  }
}

// labelSmall: w500(fontSize: AppSize.s10)
class Text11W500 extends StatelessWidget {
  const Text11W500(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.maxLines,
  });

  final String text;
  final Color? color;
  final TextAlign? textAlign;
  final int? maxLines;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: TextOverflow.ellipsis,
      style: context.textTheme.labelSmall!.copyWith(color: color),
    );
  }
}
