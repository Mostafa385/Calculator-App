import 'package:flutter/material.dart';

class CalculatorBtn extends StatelessWidget {
  final Color btnColor;
  final Color txtColor;
  final String txt;
  final VoidCallback onPress;
  final double fontSize;
  const CalculatorBtn({
    super.key,
    required this.btnColor,
    required this.txtColor,
    required this.txt,
    required this.onPress,
    required this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        margin: EdgeInsets.all(10),
        child: ElevatedButton(
          style: ButtonStyle(
            textStyle: WidgetStatePropertyAll(TextStyle(fontSize: fontSize)),
            backgroundColor: WidgetStatePropertyAll(btnColor),
            shape: WidgetStatePropertyAll(
              RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(16),
              ),
            ),
          ),
          onPressed: onPress,
          child: Text(
            txt,
            textAlign: TextAlign.center,
            softWrap: false,
            overflow: TextOverflow.visible,
            style: TextStyle(color: txtColor),
          ),
        ),
      ),
    );
  }
}
