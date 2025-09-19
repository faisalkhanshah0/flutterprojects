import 'package:flutter/material.dart';

class SecondPage extends StatelessWidget {
  const SecondPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Center(child: Text("Second Page",style: TextStyle(color: Colors.white),)),
          backgroundColor: Colors.deepPurple,
        ),
        body: Center(
          child: ElevatedButton(onPressed: (){
            Navigator.pop(context);
            // Navigator.pushNamed(context, '/FirstPage');
          }, child: Text("First Page")),
        )
      );
  }
}