import "package:flutter/material.dart";

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  String? username;
  String? password;
  GlobalKey<FormState> formstate=GlobalKey();
  bool isPressed = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
            backgroundColor: Color(0xff121212),
            leading: IconButton(
                icon: Icon(Icons.arrow_back,color: Colors.white),
                onPressed: () {
                  Navigator.pop(context);
                })),
        backgroundColor: Color(0xff121212),
        body:Padding(
          padding: const EdgeInsets.symmetric(horizontal:25),
          child: ListView(
              children:[
                SizedBox(height:25),
                Text("Login",
                    textAlign:TextAlign.start,
                    style:TextStyle(
                        color:Colors.white,
                        fontSize:32,
                        fontWeight:FontWeight.w600
                    )),
                SizedBox(height:50),
                Form(
                    key:formstate,
                    child:Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children:[
                          Text("Username",style:TextStyle(
                              color:Colors.white,
                              fontSize:16
                          )),
                          SizedBox(height:5),
                          TextFormField(style: TextStyle(color:Colors.white),
                              onSaved:(val){username=val;},
                              decoration:InputDecoration(
                                  hintText:"Enter your Username",
                                  border:OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(5),
                                      borderSide: BorderSide(
                                          color:Color(0xff979797)
                                      )))),
                          SizedBox(height:20),
                          Text("Password",style:TextStyle(
                              color:Colors.white,
                              fontSize:16
                          )),
                          SizedBox(height:5),
                          TextFormField(
                              style: TextStyle(color:Colors.white),
                              onSaved:(val){password=val;},
                              obscureText: true,
                              decoration:InputDecoration(
                                  hintText:"Enter your Password",
                                  border:OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(5),
                                      borderSide: BorderSide(
                                          color:Color(0xff979797)
                                      )))),
                          SizedBox(height:60),
                          MaterialButton(
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(5)
                              ),
                              minWidth: 327,
                              height:48,
                              color: isPressed?Color(0xff6869C5):Color(0x808687E7),
                              onPressed:(){
                                setState(() {
                                  isPressed = true;
                                });
                                formstate.currentState!.save();
                                if (formstate.currentState!.validate()) {
                                  Navigator.of(context).pushNamedAndRemoveUntil("home", (route) => false);
                                }
                              },
                              child:isPressed?Text("Login",style:TextStyle(
                                  color:Colors.white,
                                  fontSize:16,
                                  fontWeight:FontWeight.w400)):Text("Login",style:TextStyle(
                                  color:Color(0x80FFFFFF),
                                  fontSize:16,
                                  fontWeight:FontWeight.w400))
                          )])),
                SizedBox(height:40),
                Row(
                    children:[
                      Expanded(
                          child: Divider(
                            thickness: 1,
                            color:Color(0xff979797),
                          )),
                      Text("or",style:TextStyle(
                          color:Color(0xff979797),
                          fontSize:16,
                          fontWeight:FontWeight.w400
                      )),
                      Expanded(
                          child: Divider(
                            thickness: 1,
                            color:Color(0xff979797),
                          ))]),
                SizedBox(height:35),
                MaterialButton(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4),
                        side: BorderSide(color: Color(0xff8875FF),
                            width:1)
                    ),
                    height:48,
                    minWidth: 327,
                    onPressed:(){},
                    child:Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children:[
                          Image.asset("assets/images/icons/google.png",
                            fit:BoxFit.cover,width: 20,height:20,),
                          SizedBox(width:5),
                          Text("Login with Google",
                              style:TextStyle(
                                  color:Colors.white,
                                  fontSize:16,
                                  fontWeight:FontWeight.w400
                              ))])),
                SizedBox(height:15),
                MaterialButton(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4),
                        side: BorderSide(color: Color(0xff8875FF),
                            width:1)
                    ),
                    height:48,
                    minWidth: 327,
                    onPressed:(){},
                    child:Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children:[
                          Image.asset("assets/images/icons/apple.png",
                            fit:BoxFit.cover,width: 20,height:20,),
                          SizedBox(width:5),
                          Text("Login with Apple",
                              style:TextStyle(
                                  color:Colors.white,
                                  fontSize:16,
                                  fontWeight:FontWeight.w400
                              ))])),
                SizedBox(height:30),
                Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children:[
                      Text("Don't have an account?",
                          style:TextStyle(
                              color: Color(0x70FFFFFF),
                              fontSize:12,
                              fontWeight:FontWeight.w400
                          )),
                      TextButton(
                          onPressed:(){
                            Navigator.of(context).pushReplacementNamed("register");
                          },
                          child:Text("Register",
                              style:TextStyle(
                                  color:Colors.white,
                                  fontSize:12,
                                  fontWeight:FontWeight.w400
                              ))
                      )
                    ]
                )
              ]


          ),
        )
    );
  }
}