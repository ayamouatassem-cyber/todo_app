import 'package:hive_flutter/hive_flutter.dart';

class ToDoDB{


  List ToDoList = [];
  //reference our box
  final _myBox = Hive.box('mybox');

  //run this methode if this is the 1st time opening this app
void createInitialData(){
  ToDoList = [
    ["Read Book", false],
    ["Do Exercise", false],
  ];
}

//load the data drom database
void loaddata(){
  ToDoList = _myBox.get("TODOLIST");
}
//update the database
void updateDataBase(){
   _myBox.put("TODOLIST", ToDoList);

}
}
