import 'package:flutter/material.dart';
import 'package:mizan_app/l10n/app_localizations.dart';
import 'package:mizan_app/models/constants.dart';

class CustomMizanText extends StatelessWidget {
  const CustomMizanText({super.key, this.textSize});

  final double? textSize;

  @override
  Widget build(BuildContext context) {
    var applocal = AppLocalizations.of(context)!;
    return Text(
      applocal.appTitle,
      style: TextStyle(
        fontSize: textSize ?? 45,
        fontFamily: Constants.reemKufi,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}
