import'package:flutter/material.dart';
import '../Utilites/app_style.dart';
// import '../Utilities/app_style.dart';
// import '../Utilities/app_style.dart';

class TextField1 extends StatelessWidget {
  final TextEditingController controller;
  final String hint;

  const TextField1({super.key, required this.controller, required this.hint});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        style: const TextStyle(
          color: AppColor.gold,
          fontSize: 16,
          fontWeight: FontWeight.normal,
        ),
        cursorColor: AppColor.gold,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(color: AppColor.lightBlue, fontSize: 16),
          filled: true,
          fillColor: AppColor.dartBlue,
          contentPadding: const EdgeInsets.all(16),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: AppColor.gold, width: 2),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: AppColor.gold, width: 2),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: AppColor.red, width: 2),
          ),
        ),
      ),
    );
  }
}
