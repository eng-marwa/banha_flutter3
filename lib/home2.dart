import 'package:banha_flutter3/data/data_source.dart';
import 'package:banha_flutter3/model/course.dart';
import 'package:flutter/material.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  Course? selectedCourse;
  Set<Course> selectedSet = {};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            DropdownButton<Course>(
              value: selectedCourse,
              items: courses
                  .map((e) => DropdownMenuItem(value: e, child: Text(e.name)))
                  .toList(),
              onChanged: (value) {
                setState(() {
                  selectedCourse = value;
                  selectedSet.add(value!);
                });
              },
              isExpanded: true,
            ),
            SizedBox(height: 16),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                showBottomBorder: true,
                sortAscending: true,
                sortColumnIndex: 0,
                showCheckboxColumn: true,
                columns: [
                  DataColumn(
                    label: Text('Name'),
                    onSort: (columnIndex, ascending) {
                      setState(() {
                        List<Course> list = selectedSet.toList();
                        list.sort((a, b) => a.name.compareTo(b.name));
                        selectedSet.clear();
                        selectedSet.addAll(list);
                      });
                    },
                  ),
                  DataColumn(label: Text('Duration')),
                  DataColumn(label: Text('Price')),
                  DataColumn(label: Text('')),
                ],
                rows: selectedSet
                    .map(
                      (e) => DataRow(selected: e.isSelected,
                        onSelectChanged: (value) {
                          setState(() {
                            if (value == true) {
                              e.isSelected = true;
                              print('selected ${e.name}');
                            } else {
                              e.isSelected = false;
                            }
                          });
                        },
                        cells: [
                          DataCell(Text(e.name)),
                          DataCell(Text('${e.duration}')),
                          DataCell(Text('${e.price}')),
                          DataCell(
                            IconButton(
                              onPressed: () {
                                setState(() {
                                  selectedSet.remove(e);
                                });
                              },
                              icon: Icon(Icons.delete, color: Colors.red),
                            ),
                          ),
                        ],
                      ),
                    )
                    .toList(),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        height: kBottomNavigationBarHeight,
        color: Colors.blue[100],
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('No. of courses'),
                  Text(selectedSet.length.toString()),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Total Price'),
                  Text(
                    selectedSet
                        .fold(
                          0.0,
                          (previousValue, element) =>
                              previousValue + element.price,
                        )
                        .toStringAsFixed(2),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
