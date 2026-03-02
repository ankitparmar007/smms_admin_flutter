import 'package:flutter/material.dart';
import 'package:google_sign_in_web/web_only.dart' as GoogleSignInPlugin;

import '../../../common/extensions/context_extension.dart';

Widget buildGoogleWebButton(BuildContext context) {
  return Align(
    alignment: Alignment.center,
    child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: double.infinity),
      child: GoogleSignInPlugin.renderButton(
        configuration: GoogleSignInPlugin.GSIButtonConfiguration(
          theme: GoogleSignInPlugin.GSIButtonTheme.outline,
          size: GoogleSignInPlugin.GSIButtonSize.large,
          shape: GoogleSignInPlugin.GSIButtonShape.rectangular,
          minimumWidth: context.width,
          text: GoogleSignInPlugin.GSIButtonText.signin,
        ),
      ),
    ),
  );
}
