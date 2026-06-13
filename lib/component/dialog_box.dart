import 'package:flutter/material.dart';
import 'package:todo_app/component/my_button.dart';

class DialogBox extends StatelessWidget {
  final controller;
  VoidCallback onSave;
  VoidCallback onCancel;
  DialogBox({
    super.key,
    required this.controller,
    required this.onSave,
    required this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Color.fromRGBO(245, 235, 224, 1),
   content: Container(
     height: 120,
     child: Column(
       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
       children: [
         //get user input
         TextField(
           controller: controller ,
           decoration: InputDecoration(
               border: OutlineInputBorder(),
             hintText: "Add a new task",
           ),
         ),

         //buttons: save + cancel
         Row(
           mainAxisAlignment: MainAxisAlignment.end,
           children: [

             //save button
            MyButton(text: "save", onPressed: onSave),

             const SizedBox(width: 8),

             //cancel button
             MyButton(text: "cancel", onPressed: onCancel),
           ],
         )
       ],
     ),
   ),
    );
  }
}
