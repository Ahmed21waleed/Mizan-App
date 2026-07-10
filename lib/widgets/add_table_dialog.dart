import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mizan_app/l10n/app_localizations.dart';
import 'package:mizan_app/models/constants.dart';

class AddTableDialog extends StatefulWidget {
  final Function(double amount, String date, String note) onAddPressed;

  const AddTableDialog({super.key, required this.onAddPressed});

  @override
  State<AddTableDialog> createState() => _AddTableDialogState();
}

class _AddTableDialogState extends State<AddTableDialog> {
  final _installmentController = TextEditingController();
  final _dateController = TextEditingController();
  final _noteController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    var appLocal = AppLocalizations.of(context)!;

    return SingleChildScrollView(
      child: AlertDialog(
        backgroundColor: Constants.kPrimaryColor2,
        content: Padding(
          padding: const EdgeInsets.all(8.0),
          child: SizedBox(
            height: ScreenSize.height / 2.2,
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  Row(
                    children: [
                      Text(
                        'اضافة قسط جديد',
                        style: TextStyle(
                          fontFamily: Constants.handJet,
                          fontSize: ScreenSize.height / 28,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: ScreenSize.height * 0.01),
                  TextFormField(
                    keyboardType: TextInputType.phone,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    controller: _installmentController,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return appLocal.validationErrorMsg;
                      }
                      return null;
                    },
                    decoration: const InputDecoration(
                      labelText: 'القسط الشهري',
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: _dateController,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return appLocal.validationErrorMsg;
                      }
                      return null;
                    },
                    decoration: InputDecoration(labelText: appLocal.dueDate),
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: _noteController,
                    decoration: InputDecoration(labelText: appLocal.notes),
                  ),
                  const Spacer(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: Text(
                          appLocal.cancel,
                          style: TextStyle(
                            fontSize: ScreenSize.height / 50,
                            color: Colors.black,
                            fontFamily: Constants.readexPro,
                          ),
                        ),
                      ),
                      SizedBox(width: ScreenSize.width / 30),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Constants.kPrimaryColor3,
                          foregroundColor: Colors.black,
                        ),
                        onPressed: () async {
                          if (_formKey.currentState!.validate()) {
                            await widget.onAddPressed(
                              double.parse(_installmentController.text),
                              _dateController.text,
                              _noteController.text,
                            );
                            Navigator.pop(context);
                          }
                        },
                        child: Text(
                          appLocal.add,
                          style: TextStyle(
                            fontSize: ScreenSize.height / 50,
                            fontFamily: Constants.readexPro,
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
      ),
    );
  }
}
