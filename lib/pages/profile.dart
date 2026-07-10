import 'package:flutter/material.dart';
import 'package:mizan_app/core/database/sqflite_helper.dart';
import 'package:mizan_app/l10n/app_localizations.dart';
import 'package:mizan_app/models/constants.dart';
import 'package:mizan_app/models/user_model.dart';
import 'package:mizan_app/pages/login_page.dart';
import 'package:mizan_app/widgets/custom_mizan_text.dart';
import 'package:mizan_app/widgets/custom_personal_money_details.dart';
import 'package:mizan_app/widgets/edit_profile_dialog.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

Future<void> _deleteUserDetails(BuildContext context) async {
  await SqfliteHelper.deleteUser();

  await SqfliteHelper.deleteTable();

  Navigator.pushReplacement(
    context,
    MaterialPageRoute(builder: (context) => LoginPage()),
  );
}

class _ProfileState extends State<Profile> {
  @override
  Widget build(BuildContext context) {
    var appLocal = AppLocalizations.of(context)!;
    ScreenSize.intial(context);
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Constants.kPrimaryColor,
      body: SafeArea(
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                CustomMizanText(),
                ElevatedButton(
                  onPressed: () async {
                    await _deleteUserDetails(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Constants.kPrimaryColor3,
                    foregroundColor: Colors.white,
                  ),
                  child: Text(
                    appLocal.logout,
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                ),
              ],
            ),
            SizedBox(height: ScreenSize.height / 8),

            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 18),
                  height: ScreenSize.height / 1.4,
                  width: ScreenSize.width,
                  decoration: BoxDecoration(
                    color: Constants.kPrimaryColor2,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: FutureBuilder(
                    future: SqfliteHelper.loadUser(),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return Center(
                          child: CircularProgressIndicator(
                            color: Colors.purple,
                          ),
                        );
                      }
                      if (snapshot.hasError) {
                        return Text('ERROR OCCURRED');
                      }
                      if (snapshot.hasData && snapshot.data != null) {
                        UserModel user = snapshot.data as UserModel;
                        final nameController = TextEditingController(
                          text: user.name,
                        );
                        final emailController = TextEditingController(
                          text: user.email,
                        );
                        final countryController = TextEditingController(
                          text: user.country,
                        );
                        final bankBalanceController = TextEditingController(
                          text: user.bankBalance.toInt().toString(),
                        );
                        final salaryController = TextEditingController(
                          text: user.salary.toInt().toString(),
                        );

                        return Column(
                          children: [
                            SizedBox(height: ScreenSize.height / 6.5),
                            Text(
                              user.name,
                              style: TextStyle(
                                fontSize: 23,
                                fontFamily: Constants.lemonada,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            SizedBox(height: ScreenSize.height * 0.010),
                            Text(
                              user.email,
                              style: TextStyle(
                                fontSize: 18,
                                fontFamily: Constants.lemonada,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            SizedBox(height: ScreenSize.height * 0.025),
                            Container(
                              height: ScreenSize.height / 16,
                              width: ScreenSize.width / 3,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(50),
                                color: Constants.kPrimaryColor3,
                              ),
                              child: Center(
                                child: FittedBox(
                                  child: Text(
                                    user.country,
                                    style: TextStyle(
                                      fontSize: ScreenSize.width / 16,
                                      fontFamily: Constants.lemonada,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(height: ScreenSize.height * 0.025),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                CustomPersonalMoneyDetalis(
                                  moneyAmount: user.bankBalance,
                                  moneyType: appLocal.bankBalance,
                                ),
                                CustomPersonalMoneyDetalis(
                                  moneyAmount: user.salary,
                                  moneyType: appLocal.monthlySalary,
                                ),
                              ],
                            ),
                            SizedBox(height: ScreenSize.height * 0.05),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                foregroundColor: Colors.black,
                                minimumSize: Size(
                                  ScreenSize.width / 4,
                                  ScreenSize.height / 18,
                                ),
                              ),
                              onPressed: () async {
                                await showDialog(
                                  context: context,
                                  builder: (context) {
                                    return EditProfileDialog(
                                      nameController: nameController,
                                      emailController: emailController,
                                      salaryController: salaryController,
                                      bankBalanceController:
                                          bankBalanceController,
                                      countryController: countryController,
                                      userId: user.id ?? 0,
                                    );
                                  },
                                );
                                setState(() {});
                              },
                              child: FittedBox(
                                child: Text(
                                  appLocal.edit,
                                  style: TextStyle(
                                    fontSize: ScreenSize.width / 15,
                                    fontFamily: Constants.readexPro,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        );
                      }
                      return Center(child: Text('!!!! NO DATA FOUND'));
                    },
                  ),
                ),
                Positioned(
                  top: -ScreenSize.height / 10,
                  right: ScreenSize.width / 4,
                  child: Center(
                    child: CircleAvatar(
                      backgroundColor: Constants.kPrimaryColor2,
                      radius: ScreenSize.width / 4,
                      child: CircleAvatar(
                        radius: ScreenSize.width / 5,
                        backgroundImage: AssetImage('assets/images/slogan.gif'),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
