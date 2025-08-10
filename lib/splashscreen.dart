import 'dart:async';

import 'package:flutter/material.dart';
import 'package:quiz_app/login_screen.dart';
import 'package:quiz_app/wrapper_screen.dart';

class Splashscreen extends StatefulWidget {
  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {
  void initState() {
    super.initState();

   WidgetsBinding.instance.addPostFrameCallback((_) {
    precacheImage(AssetImage("assets/images/phybg.jpg"), context);
    precacheImage(AssetImage("assets/images/chembg.jpg"), context);
    precacheImage(AssetImage("assets/images/mathbg.jpg"), context);
    precacheImage(AssetImage("assets/images/gkbg.jpg"), context);
    precacheImage(AssetImage("assets/images/intro.jpg"), context);
  });

    Timer(Duration(seconds: 2), () {

      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>WrapperScreen()));


    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: [Color(0xfff5f7fa),Color(0xffc3cfe2)])
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                height: 150,
                width: 150,
                child: Image.asset("assets/images/logo.png"),
              ),
              Text("Welcome to QuizMate",style:TextStyle(fontSize: 30,color: Color.fromARGB(255, 82, 91, 107),fontFamily: "font1",fontWeight: FontWeight.bold))
            ],
          ),
        ),
      ),
    );
  }
}
