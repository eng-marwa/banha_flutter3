import 'package:banha_flutter3/data/data_source.dart';
import 'package:banha_flutter3/emp_grid.dart';
import 'package:banha_flutter3/emp_list.dart';
import 'package:banha_flutter3/extensions/string_extension.dart';
import 'package:flutter/material.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  bool isList = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(actions: [
     IconButton(onPressed: (){
      setState(() {
        isList = true;
      });
     }, icon: Icon(Icons.list)),
     IconButton(onPressed: (){
       setState(() {
         isList = false;
       });
     }, icon: Icon(Icons.grid_view)),
    ],),

    body: isList?EmpList():EmpGrid(),);
  }
}
