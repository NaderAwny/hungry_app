import 'package:flutter/material.dart';
import 'package:hungry/features/auth/view/signup_view.dart';
import 'package:hungry/root.dart';
import 'package:hungry/splash.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      
      theme: ThemeData(
        
        splashColor: Colors.transparent,
        scaffoldBackgroundColor: Colors.white),
      debugShowCheckedModeBanner: false,
    
      home:SplashView(),
    );
  }
}
