import 'package:flutter/material.dart';
import 'package:newss_app/contacts_screen.dart';
import 'package:newss_app/home_screen.dart';
//import 'package:newss_app/home_screen.dart';
//import 'package:newss_app/login_screen.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'المجلات',
      builder: (context, child) => Directionality(
        textDirection: TextDirection.rtl,
        child: child!,
      ),
      initialRoute: '/home',
      routes: {
        //'/login': (context) => const LoginScreen(),
        '/home': (context) => const HomeScreen(),
       // '/contacts': (context) => const ContactsScreen(),
      },
    );
  }
}