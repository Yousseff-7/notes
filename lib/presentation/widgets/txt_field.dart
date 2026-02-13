import 'package:flutter/material.dart';
import 'package:notes_app/core/colors.dart';

// ignore: must_be_immutable
class TxtField extends StatelessWidget {
  String hnt;
  TextEditingController controller;
  TxtField({super.key, required this.hnt,required this.controller});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: TextFormField(
        controller: controller,
        style: TextStyle(color: Colors.white),
        decoration: InputDecoration(
          filled: true,
          fillColor: ColorsMan.txtField,
          border: InputBorder.none,
          hintText: hnt,
        ),
      ),
    );
  }
}
