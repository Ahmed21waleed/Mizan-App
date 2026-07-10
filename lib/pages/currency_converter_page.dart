import 'package:flutter/material.dart';
import 'package:mizan_app/l10n/app_localizations.dart';
import 'package:mizan_app/models/constants.dart';
import 'package:mizan_app/widgets/custom_drop_down_button.dart';
import 'package:mizan_app/widgets/custom_upper_row.dart';

class CurrencyConverterPage extends StatefulWidget {
  const CurrencyConverterPage({super.key});

  @override
  State<CurrencyConverterPage> createState() => _CurrencyConverterPageState();
}

class _CurrencyConverterPageState extends State<CurrencyConverterPage> {
  final _currencyController = TextEditingController();
  final _numberController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  String? selectedCountry = '';
  double inputAmount = 0.0;
  double converterdAmount = 0.0;

  void _calculateConversion() {
    inputAmount = double.tryParse(_numberController.text) ?? 0.0;
    double? rate = Constants.moneyFelow[selectedCountry];

    converterdAmount = inputAmount / rate!;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    ScreenSize.intial(context);
    var appLocal = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: Constants.kPrimaryColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Form(
            key: _formKey,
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
                  textSize: 19,
                  fixedheight: ScreenSize.height,
                  fixedWidth: ScreenSize.width,
                  text: appLocal.currencyConverterDesc,
                ),
                SizedBox(height: ScreenSize.height / 30),
                Row(
                  children: [
                    Text(
                      appLocal.chooseCurrency,
                      style: TextStyle(
                        fontFamily: Constants.readexPro,
                        fontSize: ScreenSize.width / 25,
                      ),
                    ),
                    SizedBox(width: ScreenSize.width / 15),
                    Expanded(
                      child: CustomDropDownButton(
                        fillColor: Colors.transparent,
                        dropDownColor: Constants.kPrimaryColor3,
                        validator: (value) {
                          if (value == null || value.toString().isEmpty) {
                            return 'اختر الدولة';
                          }
                          return null;
                        },
                        onChanged: (value) {
                          selectedCountry = value;
                          _currencyController.text = value!;
                        },
                        items: Constants.currency.map((e) {
                          return DropdownMenuItem(
                            alignment: AlignmentGeometry.centerStart,
                            value: e,
                            child: Text(
                              e,
                              style: TextStyle(fontSize: ScreenSize.width / 24),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: ScreenSize.width / 23),
                SizedBox(
                  width: ScreenSize.width / 2,
                  child: TextFormField(
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return appLocal.validationErrorMsg;
                      }
                      return null;
                    },
                    controller: _numberController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      hintText: appLocal.enterAmount,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: ScreenSize.height / 25),
                ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      _calculateConversion();
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    minimumSize: Size(
                      ScreenSize.width / 2.5,
                      ScreenSize.height / 12.5,
                    ),
                    backgroundColor: Constants.kPrimaryColor3,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5),
                    ),
                    foregroundColor: Constants.kPrimaryColor,
                  ),
                  child: Text(appLocal.convert, style: TextStyle(fontSize: 30)),
                ),
                SizedBox(height: ScreenSize.height / 25),
                Container(
                  padding: EdgeInsets.symmetric(vertical: 20),
                  height: ScreenSize.height / 6.5,
                  width: ScreenSize.width / 1.5,
                  decoration: BoxDecoration(
                    color: Constants.kPrimaryColor2,
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10.0),
                    child: Column(
                      children: [
                        FittedBox(
                          child: Text(
                            '= $selectedCountry ($inputAmount)',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              fontFamily: Constants.readexPro,
                            ),
                          ),
                        ),
                        SizedBox(height: ScreenSize.height * 0.01),
                        Text(
                          'USD ${converterdAmount.toStringAsFixed(2)}',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            fontFamily: Constants.readexPro,
                          ),
                        ),
                      ],
                    ),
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
