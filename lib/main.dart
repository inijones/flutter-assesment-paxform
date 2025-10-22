import 'package:flutter/material.dart';
import 'package:paxform_health/view/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        primarySwatch: Colors.blue,
        fontFamily: 'PublicSans',
        scaffoldBackgroundColor: const Color(0xff0A61B4),
      ),
      home: const SplashScreen(),
    );
  }
}
