import 'package:flutter/material.dart';
import '../Utilites/app_style.dart';
import '../Utilities/app_style.dart';

class ContactCard extends StatelessWidget {
  final String image;
  final String name;
  final String email;
  final String phone;

  const ContactCard({
    super.key,
    required this.image,
    required this.name,
    required this.email,
    required this.phone,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.grey[900],
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            CircleAvatar(radius: 30, backgroundImage: AssetImage(image)),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: AppTextStyle.titleMedium),
                  Text(email, style: AppTextStyle.bodySmall),
                  Text(phone, style: AppTextStyle.bodySmall),
                ],
              ),
            ),
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.delete, color: AppColor.red),
            ),
          ],
        ),
      ),
    );
  }
}
