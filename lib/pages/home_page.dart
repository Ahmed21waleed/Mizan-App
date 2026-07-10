import 'package:flutter/material.dart';
import 'package:mizan_app/core/database/sqflite_helper.dart';
import 'package:mizan_app/l10n/app_localizations.dart';
import 'package:mizan_app/models/constants.dart';
import 'package:mizan_app/models/user_model.dart';
import 'package:mizan_app/pages/currency_converter_page.dart';
import 'package:mizan_app/pages/installments.dart';
import 'package:mizan_app/pages/money_analyzer.dart';
import 'package:mizan_app/pages/profile.dart';
import 'package:mizan_app/widgets/custom_details_container.dart';
import 'package:mizan_app/widgets/custom_upper_row.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    ScreenSize.intial(context);
    var appLocal = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: Constants.kPrimaryColor,

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10.0),
          child: Column(
            children: [
              SizedBox(
                width: ScreenSize.width / 1.5,
                child: Align(
                  alignment: AlignmentGeometry.centerStart,
                  child: Text(
                    appLocal.appTitle,
                    style: TextStyle(
                      fontSize: 45,
                      fontFamily: Constants.reemKufi,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              FutureBuilder(
                future: SqfliteHelper.loadUser(),
                builder: (context, snapshot) {
                  if (snapshot.hasData && snapshot.data != null) {
                    UserModel user = snapshot.data as UserModel;
                    return CustomUpperRow(
                      fixedheight: ScreenSize.height,
                      fixedWidth: ScreenSize.width,
                      text: appLocal.welcome(user.name),
                    );
                  }
                  return Text('');
                },
              ),
              Spacer(),
              CustomDetailsContainer(
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => CurrencyConverterPage(),
                  ),
                ),
                fixedheight: ScreenSize.height,
                fixedWidth: ScreenSize.width,
                text: appLocal.currencyConverter,
                image: 'assets/images/dolar.png',
              ),
              CustomDetailsContainer(
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Installments()),
                ),
                fixedheight: ScreenSize.height,
                fixedWidth: ScreenSize.width,
                text: appLocal.installments,
                image: 'assets/images/aqsat.jpg',
              ),
              CustomDetailsContainer(
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => MoneyAnalyzer()),
                ),
                fixedheight: ScreenSize.height,
                fixedWidth: ScreenSize.width,
                text: appLocal.expenseManagement,
                image: 'assets/images/masrouf.png',
              ),
              CustomDetailsContainer(
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Profile()),
                ),

                fixedheight: ScreenSize.height,
                fixedWidth: ScreenSize.width,
                text: appLocal.personalData,
                image: 'assets/images/data.jpg',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
