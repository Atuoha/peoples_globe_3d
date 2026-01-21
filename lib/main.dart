import 'package:flutter/material.dart';
import 'package:people_globe/screens/globe_screen.dart';
import 'constants/colors.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'People Globe',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: kColorBackground,
        primaryColor: kColorPrimary,
        colorScheme: ColorScheme.fromSeed(seedColor: kColorPrimary),
        useMaterial3: true,
      ),
      home: const GlobeScreen(),
    );
  }
}




