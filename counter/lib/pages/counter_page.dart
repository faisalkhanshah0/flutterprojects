import 'package:flutter/material.dart';

class CounterPage extends StatefulWidget {
  const CounterPage({super.key});

  @override
  State<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {

  int counter = 0;

  void updatecounter(){
    setState(() {
      counter++;
    });
  }
  void decreasecounter(){
    setState(() {
      counter--;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Center(child: Text("Flutter Counter App",style: TextStyle(color: Colors.white),)),backgroundColor: Colors.deepPurple,),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
          Text("You have pushed the button this many times :", style: TextStyle(color:Colors.grey.shade800,fontSize: 15),),
          Text(counter.toString(), style: TextStyle(color:Colors.grey.shade800,fontSize: 40, fontWeight: FontWeight.bold),),
          FloatingActionButton(onPressed: decreasecounter,child: Icon(Icons.remove),),          
          
        ],) 
        ),
      floatingActionButton: FloatingActionButton(onPressed: updatecounter,tooltip: 'Increment',child: Icon(Icons.add),),
     );
  }
}