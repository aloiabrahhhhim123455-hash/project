import 'package:flutter/material.dart';
import 'package:p_r/auth/login.dart';
import 'package:p_r/page/bouttm_nav_bar.dart';
import 'package:p_r/page/home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: loginpage());
  }
}
