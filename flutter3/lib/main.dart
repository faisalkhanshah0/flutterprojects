import 'package:flutter/material.dart';

void main(){
  runApp(MyWidget());

  // print("hellow world");
  // greet1();
}

  void greet1(){
    print("Hello");
  }

class MyWidget extends StatelessWidget {
  MyWidget({super.key});

  String str = "hello world";
  int age = 30;
  double pi = 3.14159;
  bool isgraduate = true;
  List arr = [1,2,3,4,5];
  List strarr = ["shah","faisal","khan"];
  // List<String> strarr = ["shah","faisal","khan"];
  Set setvar = {1,2,3,4};
  Map user = {
    'name': "shah",
    'age': 36
  };

  /*Math operator

  1 + 1 = 2
  6 - 4 = 2
  2 * 1 = 2
  4 / 2 = 2
  9 % 4 = 1

  Comparison operator

  == equals to
  != not equals to  
  >= greater than or equal to
  > greater than
  <= less than or equal to
  < less than

  Logical operator

  && => AND
  || => OR
  ! => NOT

  Control Flow

  if (condition) {
   // do something
  } else if(condition) {
   // do something else
  } else {
   // do something else
  }

    switch (expression) {
      case value:
        // do something   
        break;
      case value2:
        // do something else
        break;
      default:
        // do something else
    }

    for loop
    
    for (int i = 1;i<11;i++){
     print("hello world ="+(i*2).toString());
     print("2 X ${i} = ${i*2}");
    }

    for (var n in numbers) {

    }

  */

  /* Functions / Methods
  void greet(){
    print("Hello");
  }

  int add(int a, int b){
    return a+b;
  }


  DataStructures

  #### List ##### 

  List arr = [1,2,3,4,5];
  List strarr = ["shah","faisal","khan"];
// List<String> strarr = ["shah","faisal","khan"];

    // arr.add(6);
    // arr.remove(6);
    for (int i=0;i<strarr.length;i++){
      print(strarr[i]);
    }


#### Set #####
Set setvar = {1,2,3,4,4}; // it will keep only unique values so it will remove the last 4
 print(setvar.toList()[0]);
 or
 for x in setvar {
  print(x);
 }

 setvar.add(5);


#### Map #####
  Map user = {
    'name': "shah",
    'age': 36
  };
  user["isgraduated"] = true;

  print(user["name"]);


  */
  @override
  Widget build(BuildContext context) {
    
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(),
    );
  }
}