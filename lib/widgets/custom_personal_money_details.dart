import 'package:flutter/material.dart';
import 'package:mizan_app/models/constants.dart';

class CustomPersonalMoneyDetalis extends StatelessWidget {
  const CustomPersonalMoneyDetalis({
    super.key,
    required this.moneyAmount,
    required this.moneyType,
  });

  final double moneyAmount;
  final String moneyType;

  @override
  Widget build(BuildContext context) {
    ScreenSize.intial(context);
    return Column(
      children: [
        CircleAvatar(
          radius: ScreenSize.width / 7,
          backgroundColor: Colors.white,
          child: CircleAvatar(
            radius: ScreenSize.width / 7.5,
            backgroundColor: Constants.kPrimaryColor2,
            child: FittedBox(
              child: Text(
                moneyAmount.toInt().toString(),
                style: TextStyle(color: Colors.black),
              ),
            ),
          ),
        ),
        Text(
          moneyType,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: ScreenSize.height * 0.025,
          ),
        ),
      ],
    );
  }
}
