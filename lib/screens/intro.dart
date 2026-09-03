import 'package:flutter/material.dart';


class IntroScreen extends StatefulWidget {
  const IntroScreen({super.key});

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> {

  @override
  void initState(){
    super.initState();
    Future.delayed(Duration(seconds:3),(){
      Navigator.of(context).pushReplacementNamed("onboarding");
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff121212),
      body:Column(
        children:[
          SizedBox(height: 300),
          Center(child: Image.asset('assets/images/img_intro.png')),
          SizedBox(height:20),
          const Text("UpTodo" , style: TextStyle(
            color: Colors.white,
            fontSize: 40,
            fontWeight:FontWeight.bold ))

        ]
      )
    );
  }
}

