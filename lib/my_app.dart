import 'package:flutter/material.dart';
import 'package:flutter_bloc_app/login_page.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Test App',
      debugShowCheckedModeBanner: false,
      home: LoginPage()
    );
  }
}
