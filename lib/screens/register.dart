import "package:flutter/material.dart";
class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  String? username;
  String? password;
  String? confirmedPass;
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
                SizedBox(height:17),
                Text("Register",
                    textAlign:TextAlign.start,
                    style:TextStyle(
                        color:Colors.white,
                        fontSize:32,
                        fontWeight:FontWeight.w600
                    )),
                SizedBox(height:20),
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
                          SizedBox(height:20),
                          Text("Confirm Password",style:TextStyle(
                              color:Colors.white,
                              fontSize:16
                          )),
                          SizedBox(height:5),
                          TextFormField(
                              validator: (value){
                                if( password != confirmedPass){
                                  return "Passwords do not match";
                                }},
                              style: TextStyle(color:Colors.white),
                              onSaved:(val){confirmedPass=val;},
                              obscureText: true,
                              decoration:InputDecoration(
                                  hintText:"Confirm your Password",
                                  border:OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(5),
                                      borderSide: BorderSide(
                                          color:Color(0xff979797)
                                      )))),
                          SizedBox(height:30),
                          MaterialButton(
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(5)
                              ),
                              minWidth: 320,
                              height:46,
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
                                  fontWeight:FontWeight.w400)):Text("Register",style:TextStyle(
                                  color:Color(0x80FFFFFF),
                                  fontSize:16,
                                  fontWeight:FontWeight.w400))
                          )])),
                SizedBox(height:25),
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
                    minWidth: 320,
                    height:48,
                    onPressed:(){},
                    child:Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children:[
                          Image.asset("assets/images/icons/google.png",
                            fit:BoxFit.cover,width: 20,height:20,),
                          SizedBox(width:5),
                          Text("Register with Google",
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
                    minWidth: 320,
                    height:46,
                    onPressed:(){},
                    child:Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children:[
                          Image.asset("assets/images/icons/apple.png",
                            fit:BoxFit.cover,width: 20,height:20,),
                          SizedBox(width:5),
                          Text("Register with Apple",
                              style:TextStyle(
                                  color:Colors.white,
                                  fontSize:16,
                                  fontWeight:FontWeight.w400
                              ))])),
                SizedBox(height:15),
                Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children:[
                      Text("Already have an account?",
                          style:TextStyle(
                              color: Color(0x70FFFFFF),
                              fontSize:12,
                              fontWeight:FontWeight.w400
                          )),
                      TextButton(
                          onPressed:(){
                            Navigator.of(context).pushReplacementNamed("login");
                          },
                          child:Text("Login",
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