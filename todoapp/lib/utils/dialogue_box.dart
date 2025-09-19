import 'package:flutter/material.dart';

class DialogueBox extends StatelessWidget {
  DialogueBox({
    super.key,
    required this.controller,
    required this.onSave,
    required this.onCancel
  });

  final controller;
  VoidCallback onSave;
  VoidCallback onCancel;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.yellow.shade400,
      content: Container(
        height: 150,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              decoration: InputDecoration(border: OutlineInputBorder(), 
              hintText: "Add a new task..."),
              controller: controller,
            ),
            SizedBox(height: 25,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                MaterialButton(onPressed: onSave, child: Text("Save"),color: Colors.white,),
                SizedBox(width: 20,),
                MaterialButton(onPressed: onCancel, child: Text("Cancel"),color: Colors.white,),
              ],
            )
          ],
        ),
      ),
    );
  }
}