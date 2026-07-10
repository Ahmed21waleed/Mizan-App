import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:mizan_app/core/database/sqflite_helper.dart';
import 'package:mizan_app/models/constants.dart';
import 'package:mizan_app/models/user_model.dart';

class ExpenseItemData {
  final String imagePath;
  final String title;

  ExpenseItemData({required this.imagePath, required this.title});
}

class CustomExpenseContainer extends StatelessWidget {
  const CustomExpenseContainer({
    super.key,
    required this.title,
    required this.percentageText,
    required this.percentValue,
    required this.salaryMultiplier,
    required this.items,
  });

  final String title;
  final String percentageText;
  final double percentValue;
  final double salaryMultiplier;
  final List<ExpenseItemData> items;

  @override
  Widget build(BuildContext context) {
    ScreenSize.intial(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
      margin: EdgeInsets.only(left: ScreenSize.width / 30),
      width: ScreenSize.width / 1.5,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.black, width: 6),
      ),
      child: Column(
        children: [
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: ScreenSize.height / 35,
              fontFamily: Constants.readexPro,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: ScreenSize.height / 30),

          CircularPercentIndicator(
            radius: ScreenSize.width / 5.8,
            backgroundColor: Colors.grey.shade400,
            progressColor: Colors.green,
            percent: percentValue,
            center: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  percentageText,
                  style: TextStyle(
                    fontSize: ScreenSize.width / 20,
                    fontWeight: FontWeight.bold,
                    fontFamily: Constants.lemonada,
                  ),
                ),
                FutureBuilder(
                  future: SqfliteHelper.loadUser(),
                  builder: (context, snapshot) {
                    if (snapshot.hasData && snapshot.data != null) {
                      UserModel user = snapshot.data as UserModel;
                      final relation = user.salary * salaryMultiplier;
                      return Text(
                        relation.toInt().toString(),
                        style: TextStyle(
                          fontSize: ScreenSize.width / 20,
                          fontWeight: FontWeight.bold,
                          fontFamily: Constants.lemonada,
                        ),
                      );
                    }
                    return Text('');
                  },
                ),
              ],
            ),
          ),
          SizedBox(height: ScreenSize.height / 20),

          Expanded(
            child: ListView.separated(
              physics: NeverScrollableScrollPhysics(),
              itemCount: items.length,
              itemBuilder: (context, index) {
                return Row(
                  children: [
                    Image.asset(
                      items[index].imagePath,
                      height: ScreenSize.height / 35,
                    ),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        items[index].title,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontFamily: Constants.readexPro,
                          fontSize: ScreenSize.height / 50,
                        ),
                      ),
                    ),
                  ],
                );
              },
              separatorBuilder: (BuildContext context, int index) {
                return SizedBox(height: ScreenSize.height / 90);
              },
            ),
          ),
        ],
      ),
    );
  }
}
