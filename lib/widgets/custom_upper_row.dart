import 'package:flutter/material.dart';
import 'package:mizan_app/models/constants.dart';

class CustomUpperRow extends StatelessWidget {
  const CustomUpperRow({
    super.key,
    required this.fixedheight,
    required this.fixedWidth,
    required this.text,
    this.textSize,
  });

  final double fixedheight;
  final double fixedWidth;
  final String text;
  final double? textSize;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: fixedheight / 6.5,
      child: Stack(
        children: [
          Column(
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundImage: AssetImage('assets/images/logo (2).png'),
                  ),
                ],
              ),
            ],
          ),
          Positioned(
            top: fixedheight / 35,
            right: fixedWidth / 6,
            child: Container(
              padding: EdgeInsets.all(9),
              height: fixedheight / 8,
              width: fixedWidth / 1.35,
              decoration: BoxDecoration(
                color: Constants.kPrimaryColor2,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(18),
                  bottomLeft: Radius.circular(18),
                  bottomRight: Radius.circular(18),
                ),
              ),
              child: Text(
                text,
                style: TextStyle(
                  fontSize: textSize ?? 21,
                  fontFamily: Constants.lemonada,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
