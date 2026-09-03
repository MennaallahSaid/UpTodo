import "package:flutter/material.dart";
class Onboarding extends StatefulWidget {
  const Onboarding({super.key});

  @override
  State<Onboarding> createState() => _OnboardingState();
}

class _OnboardingState extends State<Onboarding> {
  List imgs=["assets/images/img_2.png","assets/images/img_3.png","assets/images/img_4.png"];
  int navInd=0;
  List titles=["Manage your tasks","Create daily routine","Organize your tasks"];
  List description=["You can easily manage all of your daily \ntasks in DoMe for free","In Uptodo  you can create your \npersonalized routine to stay productive","You can organize your daily tasks by \nadding your tasks into separate categories"];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Color(0xff121212),
        appBar: AppBar(
          title: GestureDetector(
            onTap: () {
              Navigator.pushNamed(context, "start");
            },
            child: Text(
              "SKIP",
              style: TextStyle(
                color: Color(0x70FFFFFF),
                fontSize: 17,
              ),
            ),
          ),
          backgroundColor: Color(0xff121212),
          titleSpacing: 25,
        ),
        body:Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children:[
              Container(
                  height:580,
                  child:PageView.builder(
                      itemCount:3,
                      onPageChanged:(val){
                        setState((){
                          navInd=val;
                        });
                      },
                      itemBuilder:(context,i){
                        return Column(
                            children:[
                              Image.asset(imgs[i],fit:BoxFit.fill,width:271,height:296),
                              SizedBox(height:40),
                              Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children:[
                                    Container(
                                      width:26.28,height:4,
                                      decoration: BoxDecoration(
                                          color:navInd==0?Color(0xDEFFFFFF):Color(0xffAFAFAF),
                                          borderRadius:BorderRadius.circular(56)
                                      ),
                                    ),SizedBox(width:8),
                                    Container(
                                      width:26.28,height:4,
                                      decoration: BoxDecoration(
                                          color:navInd==1?Color(0xDEFFFFFF):Color(0xffAFAFAF),
                                          borderRadius:BorderRadius.circular(56)
                                      ),
                                    ),SizedBox(width:8),
                                    Container(
                                        width:26.28,height:4,
                                        decoration: BoxDecoration(
                                            color:navInd==2?Color(0xDEFFFFFF):Color(0xffAFAFAF),
                                            borderRadius:BorderRadius.circular(56)
                                        ))]),
                              SizedBox(height:20),
                              Text(titles[i],style:TextStyle(
                                  fontSize: 30,
                                  fontWeight: FontWeight.w600,
                                  color:Colors.white
                              )),
                              SizedBox(height:42),
                              Text(description[i],style:TextStyle(
                                  fontSize:16,
                                  fontWeight:FontWeight.w400,
                                  color:Color(0xDEFFFFFF)
                              ),
                                  textAlign: TextAlign.center),
                              SizedBox(height:20)

                            ]);})),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal:25),
                child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children:[
                      TextButton(
                          onPressed:(){
                            Navigator.of(context).pushReplacementNamed("intro");
                          },
                          child:Text("BACK",style:TextStyle(
                              color:Color(0x70FFFFFF),
                              fontSize:17))),
                      MaterialButton(
                          minWidth: 90,
                          height: 48,
                          onPressed:(){
                            Navigator.of(context).pushNamed("startscreen");
                          },
                          color: Color(0xff8875FF),
                          child:navInd!=2?Text("NEXT",style:TextStyle(
                              color:Colors.white,
                              fontSize:16)):Text("GET STARTED",style:TextStyle(
                              color:Colors.white, fontSize:16)))


                    ]
                ),
              )
            ]
        )
    );
  }
}