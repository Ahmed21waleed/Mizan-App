import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// ignore: must_be_immutable
class CustomNumbersTextField extends StatelessWidget {
  CustomNumbersTextField({
    super.key,
    required this.labelText,
    this.validator,
    this.suffixIcon,
    required this.obsecure,
    this.controller,
  });

  final String labelText;
  String? Function(String?)? validator;
  final bool obsecure;
  final Widget? suffixIcon;
  final TextEditingController? controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextFormField(
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          controller: controller,
          obscureText: obsecure,
          validator: validator,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(
            suffixIcon: suffixIcon,
            labelText: labelText,
            labelStyle: TextStyle(
              fontSize: 20,
              color: Colors.black,
              fontWeight: FontWeight.w900,
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: Colors.red, width: 1.5),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: Colors.red, width: 1.5),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: Colors.black, width: 1.5),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(width: 2, color: Colors.deepPurple),
            ),
          ),
        ),
        SizedBox(height: 18),
      ],
    );
  }
}
