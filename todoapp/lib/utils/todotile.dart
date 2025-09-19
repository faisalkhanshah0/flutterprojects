import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

class Todotile extends StatelessWidget {

  final String taskname;
  final bool taskcompleted;
  Function(bool?)? onChanged;
  Function(BuildContext) onDelete;


  Todotile({
    super.key,
    required this.taskname,
    required this.taskcompleted,
    required this.onChanged,
    required this.onDelete
  });



  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 20,left: 20,right: 20),
      child: Slidable(
        endActionPane: ActionPane(
          motion: StretchMotion(), 
          children: [SlidableAction(
            onPressed: onDelete,
            icon: Icons.delete,
            backgroundColor: Colors.red.shade300,
            borderRadius: BorderRadius.only(topRight: Radius.circular(20), bottomRight: Radius.circular(20)),)]),
        child: Container(
                padding: EdgeInsets.all(24),
                decoration: BoxDecoration(
                    color: Colors.yellow.shade600,
                    borderRadius: BorderRadius.circular(10)
                ),
                child: Row(
                    children: [
                      Checkbox(value: taskcompleted, onChanged: onChanged, activeColor: Colors.black,),
                      Text(taskname,style: TextStyle(decoration: taskcompleted?  TextDecoration.lineThrough:TextDecoration.none)),
                    ],
                  ),
            ),
      ),
      );
  }
}