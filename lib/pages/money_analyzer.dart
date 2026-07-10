import 'package:flutter/material.dart';
import 'package:mizan_app/core/database/sqflite_helper.dart';
import 'package:mizan_app/l10n/app_localizations.dart';
import 'package:mizan_app/models/constants.dart';
import 'package:mizan_app/models/user_model.dart';
import 'package:mizan_app/widgets/custom_expense_container.dart';
import 'package:mizan_app/widgets/custom_upper_row.dart';

class MoneyAnalyzer extends StatelessWidget {
  const MoneyAnalyzer({super.key});

  @override
  Widget build(BuildContext context) {
    ScreenSize.intial(context);
    var appLocal = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: Constants.kPrimaryColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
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
                CustomUpperRow(
                  textSize: ScreenSize.width * 0.045,
                  fixedheight: ScreenSize.height,
                  fixedWidth: ScreenSize.width,
                  text: appLocal.expensePageDesc,
                ),
                SizedBox(height: ScreenSize.height / 100),
                FutureBuilder(
                  future: SqfliteHelper.loadUser(),
                  builder: (context, snapshot) {
                    if (snapshot.hasData && snapshot.data != null) {
                      UserModel user = snapshot.data as UserModel;
                      return Container(
                        width: ScreenSize.width / 1.9,
                        height: ScreenSize.height / 12,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          color: Constants.kPrimaryColor3,
                        ),
                        child: Center(
                          child: FittedBox(
                            child: Text(
                              user.salary.toInt().toString(),
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: ScreenSize.width / 15,
                              ),
                            ),
                          ),
                        ),
                      );
                    }
                    return Text('');
                  },
                ),
                SizedBox(height: 15),
                SizedBox(
                  height: ScreenSize.height / 1.75,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      CustomExpenseContainer(
                        title: appLocal.fixedExpenses,
                        percentageText: '50%',
                        percentValue: 0.5,
                        salaryMultiplier: 0.5,
                        items: [
                          ExpenseItemData(
                            imagePath: 'assets/images/l1.png',
                            title: 'فواتير الكهرباء والمياه',
                          ),
                          ExpenseItemData(
                            imagePath: 'assets/images/l2.png',
                            title: 'مصاريف التعليم',
                          ),
                          ExpenseItemData(
                            imagePath: 'assets/images/l3.png',
                            title: 'الرعاية الصحية',
                          ),
                          ExpenseItemData(
                            imagePath: 'assets/images/l4.png',
                            title: 'النقل',
                          ),
                          ExpenseItemData(
                            imagePath: 'assets/images/l5.png',
                            title: 'الاتصالات',
                          ),
                        ],
                      ),
                      CustomExpenseContainer(
                        title: appLocal.variableExpenses,
                        percentageText: '30%',
                        percentValue: 0.3,
                        salaryMultiplier: 0.3,
                        items: [
                          ExpenseItemData(
                            imagePath: 'assets/images/l4.png',
                            title: 'التسوق',
                          ),
                          ExpenseItemData(
                            imagePath: 'assets/images/l5.png',
                            title: 'الأنشطة الترفيهية',
                          ),
                          ExpenseItemData(
                            imagePath: 'assets/images/l7.png',
                            title: 'الرحلات',
                          ),
                          ExpenseItemData(
                            imagePath: 'assets/images/l8.png',
                            title: 'الهدايا',
                          ),
                        ],
                      ),
                      CustomExpenseContainer(
                        title: appLocal.savings,
                        percentageText: '20%',
                        percentValue: 0.2,
                        salaryMultiplier: 0.2,
                        items: [
                          ExpenseItemData(
                            imagePath: 'assets/images/l9.png',
                            title: 'زيادة المدخرات',
                          ),
                          ExpenseItemData(
                            imagePath: 'assets/images/l10.png',
                            title: 'تعجيل سداد الديون',
                          ),
                          ExpenseItemData(
                            imagePath: 'assets/images/l10.png',
                            title: 'حالات الطوارئ',
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
