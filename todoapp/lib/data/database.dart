import 'package:hive/hive.dart';

class TodoDatabase {

  List Todolist = [];
  final _mybox = Hive.box('mybox');

  void createInitialData(){
    Todolist = [["Make Tutorial",false],["Do Exercise",false]];
  }

  void loadDatabase(){
    Todolist = _mybox.get('TODOLIST');
  }

  void updateDatabase(){
    _mybox.put('TODOLIST',Todolist);
  }
  
}