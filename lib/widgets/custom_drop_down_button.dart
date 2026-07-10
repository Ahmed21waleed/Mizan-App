import 'package:flutter/material.dart';
import 'package:mizan_app/models/constants.dart';

class CustomDropDownButton extends StatelessWidget {
  const CustomDropDownButton({
    super.key,
    this.fillColor,
    this.onChanged,
    this.items,
    this.dropDownColor,
    this.validator,
  });

  final Color? fillColor;
  final Color? dropDownColor;
  final List<DropdownMenuItem<dynamic>>? items;
  final void Function(dynamic)? onChanged;
  final String? Function(dynamic)? validator;

  @override
  Widget build(BuildContext context) {
    ScreenSize.intial(context);
    return DropdownButtonFormField(
      validator: validator,
      isExpanded: true,
      dropdownColor: dropDownColor,
      decoration: InputDecoration(fillColor: fillColor, filled: true),
      items: items,
      onChanged: onChanged,
    );
  }
}
