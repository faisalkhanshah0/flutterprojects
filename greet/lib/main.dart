import 'package:flutter/material.dart';

void main(){
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {  

  TextEditingController _mycontroller = TextEditingController();
  String user = "";
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: Center(child: Text("Todo App",style: TextStyle(color: Colors.white),)),backgroundColor: Colors.deepPurple,),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(user),
              TextField(
                controller: _mycontroller,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: "Type your input...",
                  
                ),
              ),
              ElevatedButton(onPressed: greetUser, child: Text("Greet!"))
            ],
          )
          ),
      ),
    );
  }

  void greetUser() {
    setState(() {
      user = "Hello ${_mycontroller.text}";
    });
  }
}