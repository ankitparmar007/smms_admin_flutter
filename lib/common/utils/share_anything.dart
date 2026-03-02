import 'package:share_plus/share_plus.dart';

import 'snack_bars/custom_snack_bar.dart';

class ShareAnything {
  static Future<void> share({required String message, String? title}) async {
    try {
      await SharePlus.instance.share(
        ShareParams(text: message, subject: title),
      );
    } catch (error) {
      Snack.error(error.toString());
    }
  }
}
