import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:todoapp/data/database.dart';
import 'package:todoapp/utils/dialogue_box.dart';
import 'package:todoapp/utils/todotile.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  final _mybox = Hive.box('mybox');
  TodoDatabase db = TodoDatabase();

  @override
  void initState() {
    if(_mybox.get('TODOLIST') == null){
      db.createInitialData();
    } else{
      db.loadDatabase();
    }

    super.initState();
  }

  final _controller = TextEditingController();
  void onSave(){
    Navigator.of(context).pop();
    setState(() {
      db.Todolist.add([_controller.text,false]);
      _controller.clear();
    });
    db.updateDatabase();
  }
  void onCancel(){
    _controller.clear();
    Navigator.of(context).pop();
  }

  void checkBoxChanged(value, index){
    setState(() {
      db.Todolist[index][1] = value;
    });
    db.updateDatabase();
  }

 void onDelete(index){
  setState(() {
    db.Todolist.removeAt(index);  
  });
  db.updateDatabase();
 }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Center(child: Text("TO DO")),elevation: 0,backgroundColor: Colors.yellow.shade600,),
      backgroundColor: Colors.yellow.shade200,
      floatingActionButton: FloatingActionButton(onPressed: addnotes, child: Icon(Icons.add), backgroundColor: Colors.yellow.shade600,shape: CircleBorder(),),
      body: ListView.builder(itemBuilder: (context,index) {
        return Todotile(taskname: db.Todolist[index][0],taskcompleted: db.Todolist[index][1],onChanged: (value) => checkBoxChanged(value, index), onDelete: (context) => onDelete(index),);
      },itemCount: db.Todolist.length,)
    );
  }

  void addnotes() {
    showDialog(context: context, builder: (context) {
      return DialogueBox(controller: _controller,onCancel: onCancel,onSave: onSave,);
    });
    // setState(() {
    //   Todolist.add(["blah blah",false]);
    // });
  }
}