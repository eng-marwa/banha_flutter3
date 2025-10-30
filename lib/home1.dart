import 'package:banha_flutter3/model/course.dart';
import 'package:flutter/material.dart';

import 'data/data_source.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  Course? selectedCourse;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          //ListView.builder(
          Column(
            children: courses
                .map(
                  (e) => RadioListTile<Course>(
                    value: e,
                    title: Text(e.name),
                    subtitle: Text(e.description ?? ''),
                    groupValue: selectedCourse,
                    onChanged: (value) {
                      setState(() {
                        selectedCourse = value;
                      });
                    },
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}
