import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

class TodoApp extends StatefulWidget {
  const TodoApp({super.key});

  @override
  State<TodoApp> createState() => _TodoAppState();
}

class _TodoAppState extends State<TodoApp> {

  late Box box;

  TextEditingController taskController=TextEditingController();
  List<String> todoTasklist=[];


  void initState(){
    super.initState();
    openBox();
  }

  void saveTodoList(){
    box.put('todoitems',todoTasklist);
  }

  void addTodoitems(){
    if(taskController.text.isEmpty){
      todoTasklist.add(taskController.text);
    }
    saveTodoList();
     taskController.clear();
    
  }

  void deleteTodoitems(int index){
    todoTasklist.removeAt(index);
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Todo App"),backgroundColor: Colors.blue,centerTitle: true),
      body: Column(
        children: [
          ListView.builder(itemBuilder: (context, index){
            return ListTile(
              title: Text(todoTasklist[index]),
              trailing: IconButton(onPressed: (){
                deleteTodoitems(index);
              }, icon: Icon(Icons.delete)),
            );
          }),
        ],
        
      ),
      floatingActionButton: FloatingActionButton(onPressed: (){
        showModalBottomSheet(context: context, builder: (BuildContext context){\
        
        return Container(

          child: Column(
            children: [
              TextField(
            controller: taskController,
            decoration: InputDecoration(labelText: "Enter a Task")),
          ElevatedButton(onPressed: (){
            addTodoitems();
          }, child: Text("Add")),
          SizedBox(width: 5),
          ElevatedButton(onPressed: (){
            Navigator.pop(context);
          }, child: Text("Cancel")),
            ],
          ),

        );
        
        });
      },child: Text("+"),
      
      
    ));
  }
}