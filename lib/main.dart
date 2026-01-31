import 'package:flutter/material.dart';
import 'UI/screens/splash_screen.dart';
import 'UI/screens/screen_one.dart';
import 'UI/screens/add_new_contact_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: SplashScreen.routeName,
      routes: {
        SplashScreen.routeName: (_) => const SplashScreen(),
        ScreenOne.routeName: (_) => const ScreenOne(),
        AddNewContact.routeName: (_) => const AddNewContact(),
      },
    );
  }
}
