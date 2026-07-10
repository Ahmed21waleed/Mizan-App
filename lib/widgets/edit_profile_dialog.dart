import 'package:flutter/material.dart';
import 'package:mizan_app/core/database/sqflite_helper.dart';
import 'package:mizan_app/l10n/app_localizations.dart';
import 'package:mizan_app/models/constants.dart';
import 'package:mizan_app/models/user_model.dart';
import 'package:mizan_app/widgets/custom_drop_down_button.dart';
import 'package:mizan_app/widgets/custom_numbers_textfield.dart';
import 'package:mizan_app/widgets/custom_textfield.dart';

class EditProfileDialog extends StatefulWidget {
  const EditProfileDialog({
    super.key,
    required this.nameController,
    required this.emailController,
    required this.salaryController,
    required this.bankBalanceController,
    required this.countryController,
    required this.userId,
  });

  final TextEditingController nameController;
  final TextEditingController emailController;
  final TextEditingController salaryController;
  final TextEditingController bankBalanceController;
  final TextEditingController countryController;
  final int userId;

  @override
  State<EditProfileDialog> createState() => _EditProfileDialogState();
}

class _EditProfileDialogState extends State<EditProfileDialog> {
  bool isFirstObscured = true;
  bool isSecondObscured = true;
  String selectedCountry = 'مصر';
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final appLocal = AppLocalizations.of(context)!;
    return AlertDialog(
      content: SingleChildScrollView(
        child: SizedBox(
          height: ScreenSize.height / 1.7,
          width: ScreenSize.width,
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                Row(
                  children: [
                    Text(
                      appLocal.editPersonalData,
                      style: TextStyle(fontSize: ScreenSize.width / 18),
                    ),
                  ],
                ),
                SizedBox(height: ScreenSize.height * 0.02),

                CustomLoginTextField(
                  controller: widget.nameController,
                  labelText: 'الاسم',
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return appLocal.fieldRequired;
                    }
                    return null;
                  },
                ),

                CustomLoginTextField(
                  controller: widget.emailController,
                  labelText: 'الايميل',
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return appLocal.fieldRequired;
                    }
                    return null;
                  },
                ),

                CustomNumbersTextField(
                  controller: widget.salaryController,
                  labelText: 'الراتب الشهري',
                  obsecure: isFirstObscured,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return appLocal.validationErrorMsg;
                    }
                    return null;
                  },
                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        isFirstObscured = !isFirstObscured;
                      });
                    },
                    icon: Icon(
                      isFirstObscured ? Icons.visibility : Icons.visibility_off,
                    ),
                  ),
                ),

                CustomNumbersTextField(
                  controller: widget.bankBalanceController,
                  labelText: 'الرصيد البنكي',
                  obsecure: isSecondObscured,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return appLocal.validationErrorMsg;
                    }
                    return null;
                  },
                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        isSecondObscured = !isSecondObscured;
                      });
                    },
                    icon: Icon(
                      isSecondObscured
                          ? Icons.visibility
                          : Icons.visibility_off,
                    ),
                  ),
                ),

                SizedBox(height: ScreenSize.height * 0.02),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text(
                      ' اختر الدولة :',
                      style: TextStyle(
                        fontSize: 25,
                        fontFamily: Constants.readexPro,
                      ),
                    ),
                    SizedBox(width: ScreenSize.width / 16),
                    Expanded(
                      child: CustomDropDownButton(
                        validator: (value) {
                          if (value != null && value.toString().isEmpty) {
                            return 'اختر الدولة';
                          }
                          return null;
                        },
                        onChanged: (value) {
                          selectedCountry = value;
                          widget.countryController.text = value!;
                        },
                        dropDownColor: Constants.kPrimaryColor3,
                        items: Constants.countries
                            .map(
                              (e) => DropdownMenuItem(
                                alignment: AlignmentGeometry.centerStart,
                                value: e,
                                child: FittedBox(child: Text(e)),
                              ),
                            )
                            .toList(),
                      ),
                    ),
                  ],
                ),
                Spacer(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: FittedBox(
                        child: Text(
                          appLocal.cancel,
                          style: TextStyle(
                            fontSize: ScreenSize.width / 15,
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () async {
                        if (_formKey.currentState!.validate()) {
                          await SqfliteHelper.updateUser(
                            UserModel(
                              id: widget.userId,
                              name: widget.nameController.text,
                              email: widget.emailController.text,
                              country: widget.countryController.text,
                              bankBalance: double.parse(
                                widget.bankBalanceController.text,
                              ),
                              salary: double.parse(
                                widget.salaryController.text,
                              ),
                            ),
                          );

                          Navigator.pop(context);
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        minimumSize: Size(
                          ScreenSize.width / 12,
                          ScreenSize.height / 19,
                        ),
                        backgroundColor: Constants.kPrimaryColor3,
                        foregroundColor: Colors.white,
                      ),
                      child: FittedBox(
                        child: Text(
                          appLocal.save,
                          style: TextStyle(
                            fontSize: ScreenSize.width / 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
