import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:quiz_app/home_screen.dart';
import 'package:quiz_app/login_screen.dart';
import 'package:quiz_app/signup_screen.dart';
import 'package:quiz_app/splashscreen.dart';
import 'package:quiz_app/quizpage.dart';
import 'package:quiz_app/wrapper_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'QuizMate',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(),
      home: Splashscreen(),
    );
  }
}

