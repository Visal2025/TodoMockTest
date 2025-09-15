import 'package:exam_test/todo_app.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

void main() async{
  await Hive.initFlutter();
  var box=Hive.openBox('my box');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: TodoApp(),
      debugShowCheckedModeBanner: false,
    );
  }
}