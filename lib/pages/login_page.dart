import 'package:flutter/material.dart';
import 'package:mizan_app/core/database/sqflite_helper.dart';
import 'package:mizan_app/l10n/app_localizations.dart';
import 'package:mizan_app/models/constants.dart';
import 'package:mizan_app/models/user_model.dart';
import 'package:mizan_app/pages/home_page.dart';
import 'package:mizan_app/widgets/custom_drop_down_button.dart';
import 'package:mizan_app/widgets/custom_numbers_textfield.dart';
import 'package:mizan_app/widgets/custom_textfield.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  String? selectedCountry;
  bool isFirstObscured = true;
  bool isSecondObscured = true;
  final _nameController = TextEditingController();

  final _emailController = TextEditingController();

  final _salaryController = TextEditingController();

  final _balanceController = TextEditingController();

  final _countryController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    var appLocal = AppLocalizations.of(context)!;
    ScreenSize.intial(context);
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: SingleChildScrollView(
            physics: AlwaysScrollableScrollPhysics(),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  SizedBox(height: 10),
                  Text(
                    appLocal.appTitle,
                    style: TextStyle(
                      fontSize: 35,
                      fontFamily: Constants.lemonada,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(
                    height: ScreenSize.height / 2.8,
                    child: Image.asset(
                      'assets/images/login.gif',
                      fit: BoxFit.fill,
                      width: ScreenSize.width,
                    ),
                  ),
                  CustomLoginTextField(
                    labelText: appLocal.name,
                    controller: _nameController,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return appLocal.fieldRequired;
                      }
                      return null;
                    },
                  ),
                  CustomLoginTextField(
                    labelText: appLocal.email,
                    controller: _emailController,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return appLocal.fieldRequired;
                      }
                      return null;
                    },
                  ),
                  CustomNumbersTextField(
                    controller: _salaryController,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return appLocal.validationErrorMsg;
                      }
                      return null;
                    },
                    obsecure: isFirstObscured,
                    labelText: appLocal.monthlySalary,
                    suffixIcon: IconButton(
                      onPressed: () {
                        isFirstObscured = !isFirstObscured;
                        setState(() {});
                      },
                      icon: Icon(
                        isFirstObscured
                            ? Icons.visibility
                            : Icons.visibility_off,
                      ),
                    ),
                  ),
                  CustomNumbersTextField(
                    controller: _balanceController,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return appLocal.validationErrorMsg;
                      }
                      return null;
                    },
                    labelText: appLocal.bankBalance,
                    suffixIcon: IconButton(
                      onPressed: () {
                        isSecondObscured = !isSecondObscured;
                        setState(() {});
                      },
                      icon: Icon(
                        isSecondObscured
                            ? Icons.visibility
                            : Icons.visibility_off,
                      ),
                    ),
                    obsecure: isSecondObscured,
                  ),
                  SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Text(
                        appLocal.chooseCountry,
                        style: TextStyle(
                          fontFamily: Constants.readexPro,
                          fontSize: 24,
                        ),
                      ),
                      SizedBox(
                        width: ScreenSize.width / 3,
                        child: CustomDropDownButton(
                          dropDownColor: Constants.kPrimaryColor3,
                          onChanged: (value) {
                            selectedCountry = value;
                            _countryController.text = value!;
                            setState(() {});
                          },
                          fillColor: Constants.kPrimaryColor2,
                          items: Constants.countries.map((e) {
                            return DropdownMenuItem(value: e, child: Text(e));
                          }).toList(),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 25),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      backgroundColor: Constants.kPrimaryColor3,
                      foregroundColor: Colors.black,
                    ),
                    onPressed: () async {
                      if (_formKey.currentState!.validate()) {
                        UserModel user = UserModel(
                          name: _nameController.text,
                          email: _emailController.text,
                          country: _countryController.text,
                          bankBalance: double.parse(_balanceController.text),
                          salary: double.parse(_salaryController.text),
                        );

                        await SqfliteHelper.insertUser(user);

                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (context) => HomePage()),
                        );
                      }
                    },
                    child: Text(
                      appLocal.register,
                      style: TextStyle(
                        fontFamily: Constants.handJet,
                        fontSize: 25,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
