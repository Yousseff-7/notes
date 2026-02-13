import 'package:flutter/material.dart';
import 'package:notes_app/core/colors.dart';

class Button extends StatelessWidget {
  final String txt;
  const Button({super.key, required this.txt});
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48,
      width: 312,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(5),
      ),
      child: Center(
        child: Text(
          txt,
          style: TextStyle(
            color: ColorsMan.primary,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
