import 'dart:developer';

import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

import 'platform.dart';
import 'snack_bars/custom_snack_bar.dart';

class LaunchAnything {
  static Future<void> externalApp({required String url}) async {
    try {
      await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
    } on PlatformException catch (error) {
      Snack.error(error.message ?? 'Unable to find url');
    }
  }

  /// Open whatsapp
  static Future<void> openWhatsapp({
    required String number,
    required String message,
  }) async {
    var androidUrl = 'whatsapp://send?phone=$number&text=${Uri.parse(message)}';
    var iosUrl = 'https://wa.me/$number?text=${Uri.parse(message)}';

    if (CurrentPlatform.type == PlatFormType.android) {
      /// Android
      await externalApp(url: androidUrl);
    } else {
      /// This is for all platforms except Android
      await externalApp(url: iosUrl);
    }
  }

  /// Make a phone call
  static Future<void> makeCall({required String phoneNumber}) async {
    final telUrl = 'tel:$phoneNumber';
    try {
      log('make call');
      await externalApp(url: telUrl);
    } catch (error) {
      Snack.error('Unable to make a call');
    }
  }
}
