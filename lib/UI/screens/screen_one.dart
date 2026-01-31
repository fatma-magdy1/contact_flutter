import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../Utilites/app_style.dart';
import '../Utilities/app_style.dart';
import '../widgets/action_elevated_button.dart';

class ScreenOne extends StatelessWidget {
  static const routeName = "ScreenOne";
  const ScreenOne({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.dartBlue,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              const Spacer(),
              Lottie.asset("assets/animation/list_purple.json", width: 250),
              const SizedBox(height: 20),
              Text(
                "There is no Contacts Added here",
                style: AppTextStyle.titleMedium,
                textAlign: TextAlign.center,
              ),
              const Spacer(),
            ],
          ),
        ),
      ),
      floatingActionButton: const ActionElevatedButton(),
    );
  }
}
