import 'package:flutter/material.dart';


class Startscreen extends StatefulWidget {
  const Startscreen({super.key});

  @override
  State<Startscreen> createState() => _StartscreenState();
}

class _StartscreenState extends State<Startscreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff121212),
      appBar: AppBar(
          backgroundColor: const Color(0xff121212),
          leading: IconButton(
              icon: const Icon(Icons.arrow_back,color: Colors.white),
              onPressed: () {
                Navigator.pop(context);
              })),
      body: Column(
        children: [
          const SizedBox(height:10,),
          const Center(child: Text("Welcome to UpTodo" , style: TextStyle(
           color: Colors.white,
            fontSize:20, fontWeight:FontWeight.bold
          ),),),

          const SizedBox(height:30),
          const Center(child: Text("Please login to your account or create new account to continue" , style: TextStyle(
              color: Colors.white,
              fontSize:10
          ),),),

          const SizedBox(height: 250),

      MaterialButton(
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(4)),
          onPressed:(){
            Navigator.of(context).pushNamed("login");
          },
          minWidth: 327,
          height:48,
          color:Color(0xff8875FF),
          child:Text("LOGIN",
              style:TextStyle(
                  color:Colors.white,
                  fontSize:14,
                  fontWeight:FontWeight.w400
              ))
      ),
      SizedBox(height:30),
      MaterialButton(
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(4),
              side: BorderSide(color: Color(0xff8875FF),
                  width:2)
          ),
          height:48,
          minWidth: 327,
          onPressed:(){
            Navigator.of(context).pushNamed("register");
          },
          child:Text("CREATE ACCOUNT",
              style:TextStyle(
                  color:Colors.white,
                  fontSize:14,
                  fontWeight:FontWeight.w400
              ))
      )
        ,


      ]),
    );
  }
}
