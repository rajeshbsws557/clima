import 'package:flutter/material.dart';
import 'constants.dart';

class FlatButton extends StatelessWidget {
  const FlatButton({super.key, required this.onPress, this.text, this.icon});
  final VoidCallback onPress;
  final String? text;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return TextButton(
        onPressed: onPress,
        child: Text(
          text!,
          style: kButtonTextStyle,
        ),
    );
  }
}
