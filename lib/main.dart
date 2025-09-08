import 'package:flutter/material.dart';
import 'package:jibly/views/pages/onboarding_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Jibly',
      theme: ThemeData(
        // TODO: define Futura as primary fontstyle
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        fontFamily: "Montserrat", // confirm if we're using this font 
      ),
      initialRoute: "/onboarding",
      routes: {"/onboarding": (context) => const OnboardingPage()},
    );
  }
}
