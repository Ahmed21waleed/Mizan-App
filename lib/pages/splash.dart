import 'package:flutter/material.dart';
import 'package:mizan_app/core/database/sqflite_helper.dart';
import 'package:mizan_app/l10n/app_localizations.dart';
import 'package:mizan_app/models/constants.dart';
import 'package:mizan_app/pages/home_page.dart';
import 'package:mizan_app/pages/login_page.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  @override
  void initState() {
    _startSplash();
    super.initState();
  }

  Future<void> _startSplash() async {
    await Future.delayed(Duration(seconds: 3));

    final user = await SqfliteHelper.loadUser();
    if (user == null) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => LoginPage()),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => HomePage()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    var appLocal = AppLocalizations.of(context)!;
    ScreenSize.intial(context);
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset('assets/images/mizan.png'),
          Text(
            appLocal.appTitle,
            style: TextStyle(
              color: Colors.white,
              fontSize: ScreenSize.height / 15,
              fontFamily: Constants.gulzar,
            ),
          ),
        ],
      ),
    );
  }
}
