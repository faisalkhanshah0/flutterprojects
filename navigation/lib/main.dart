import 'package:flutter/material.dart';
import 'package:navigation/pages/first_page.dart';
import 'package:navigation/pages/home_page.dart';
import 'package:navigation/pages/second_page.dart';
import 'package:navigation/pages/settings_page.dart';

void main(){
  runApp(MyWidget());
}

class MyWidget extends StatelessWidget {
  MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: FirstPage(),
      routes: {
        '/FirstPage': (context) => FirstPage(),
        '/SecondPage': (context) => SecondPage(),
        '/home': (context) => HomePage(),
        '/settings': (context) => SettingsPage(),
      },
    );
  }
}