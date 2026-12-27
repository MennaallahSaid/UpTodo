import 'package:flutter/material.dart';
import 'package:uptodo/screens/intro.dart';
import 'package:uptodo/screens/onboading.dart';
import 'package:uptodo/screens/startscreen.dart';
import 'package:uptodo/screens/login.dart';
import 'package:uptodo/screens/register.dart';

void main() {
  runApp(const MyApp());

}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home:IntroScreen()
        ,
        routes:{
    "home":(context)=>const Scaffold(body: Center(child: Text("Home - coming soon"))),
    "onboarding":(context)=>Onboarding(),
    "intro":(context)=>IntroScreen(),
    "startscreen" :(context)=>Startscreen(),
     "login" : (context)=>LoginScreen(),
     "register": (context)=>RegisterScreen()
    }
    );
  }
}
