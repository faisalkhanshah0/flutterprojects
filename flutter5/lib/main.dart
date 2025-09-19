import 'package:flutter/material.dart';

void main(){
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  List arr = ["shah","faisal","Khan","johny"];
  int count = 0;
  void tapfunc(){
    ++count;
    print("user tapped : ${count}");
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Center(
          child: GestureDetector(
            onTap: tapfunc,
            child: Container(
              height: 300,
              width: 300,
              child: Center(child: Text("Tap me! ${count}")),
              color: Colors.deepPurple,
          )),
        )
      ),
    );
  }
}