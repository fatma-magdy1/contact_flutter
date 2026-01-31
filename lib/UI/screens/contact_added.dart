import 'package:flutter/material.dart';
import '../Utilites/app_style.dart';
import '../Utilities/app_style.dart';

class ContactAdded extends StatelessWidget {
  final String imagePath;
  final String name;
  final String phone;
  final String email;

  const ContactAdded({
    super.key,
    required this.imagePath,
    required this.name,
    required this.phone,
    required this.email,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.dartBlue,
      appBar: AppBar(
        backgroundColor: AppColor.dartBlue,
        title: const Text("Contact"),
      ),
      body: Column(
        children: [
          const SizedBox(height: 30),
          CircleAvatar(radius: 60, backgroundImage: AssetImage(imagePath)),
          const SizedBox(height: 10),
          Text(name, style: AppTextStyle.titleLarge),
          Text(phone, style: AppTextStyle.bodySmall),
          Text(email, style: AppTextStyle.bodySmall),
          IconButton(
            icon: const Icon(Icons.delete, color: AppColor.red),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }
}
