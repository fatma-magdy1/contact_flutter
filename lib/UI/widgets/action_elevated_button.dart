import 'package:flutter/material.dart';
import '../screens/add_new_contact_screen.dart';

class ActionElevatedButton extends StatelessWidget {
  const ActionElevatedButton({super.key});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      backgroundColor: Colors.white,
      child: const Icon(Icons.add, size: 30),
      onPressed: () {
        Navigator.pushNamed(context, AddNewContact.routeName);
      },
    );
  }
}
