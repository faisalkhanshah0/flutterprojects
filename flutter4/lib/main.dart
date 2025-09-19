import 'package:flutter/material.dart';

void main(){
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Center(child: Text("My App Bar",style: TextStyle(color: Colors.white),)),
          backgroundColor: Colors.deepPurple,
          elevation: 0,
          leading: Icon(Icons.menu, color: Colors.white,),
          actions: [
            IconButton(onPressed: (){print("button pressed");}, icon: Icon(Icons.logout, color: Colors.white,))
          ],
        ),
        backgroundColor: Colors.deepPurple.shade200,
        body: Center(
          child: Container(
            height: 300,
            width: 300,
            decoration: BoxDecoration(
              color: Colors.deepPurple,
              borderRadius: BorderRadius.circular(20)
            ),
            padding: EdgeInsets.all(25),
            child: Icon(
                  Icons.favorite,
                  size: 64,
                  color: Colors.white,
                ),
          ),
        ),
      ),
    );
  }
}