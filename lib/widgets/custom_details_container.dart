import 'package:flutter/material.dart';
import 'package:mizan_app/models/constants.dart';

// ignore: must_be_immutable
class CustomDetailsContainer extends StatelessWidget {
  CustomDetailsContainer({
    super.key,
    required this.fixedheight,
    required this.fixedWidth,
    required this.text,
    this.onTap,
    required this.image,
  });

  final double fixedheight;
  final double fixedWidth;
  final String text;
  final String image;
  void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 10),
            height: fixedheight / 6.8,
            width: fixedWidth,
            decoration: BoxDecoration(
              color: Constants.kPrimaryColor3,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Expanded(
                  child: Text(
                    maxLines: 2,
                    text,
                    style: TextStyle(
                      fontSize: 28,
                      color: Colors.white,
                      fontFamily: Constants.handJet,
                    ),
                  ),
                ),
                CircleAvatar(radius: 50, backgroundImage: AssetImage(image)),
              ],
            ),
          ),
          SizedBox(height: 20),
        ],
      ),
    );
  }
}
