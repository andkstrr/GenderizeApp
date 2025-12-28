import 'package:flutter/material.dart';
import 'package:genderize_app/pages/home.dart';

void main() {
  runApp(const GenderizeApp());
}

class GenderizeApp extends StatelessWidget {
  const GenderizeApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Genderize App',
      home: const HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}