import 'package:banha_flutter3/extensions/string_extension.dart';
import 'package:flutter/material.dart';

import 'data/data_source.dart';

class EmpGrid extends StatelessWidget {
  const EmpGrid({super.key});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    double childAspectRatio = size.width / (size.height / 2);
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing:5 ,mainAxisSpacing: 10,childAspectRatio: childAspectRatio
      ),
      itemBuilder: (context, index) => GestureDetector(onTap: () {
        print('Tapped on ${employees[index].name}');
      },
        child: Card(
          child: Column(mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 40,
                backgroundImage: employees[index].image != null
                    ? NetworkImage(employees[index].image!)
                    : null,
                child: employees[index].image == null
                    ? Text(employees[index].name.getLeadingLetters())
                    : null,
              ),
              SizedBox(height: 6),
              Text(
                employees[index].name,
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 4),
              Text(
                employees[index].position,
                style: TextStyle(fontSize: 14, color: Colors.grey[600]),
              ),
              SizedBox(height: 6,),
              Row(mainAxisAlignment: MainAxisAlignment.center,children: [
                IconButton(
                  onPressed: employees[index].phone != null
                      ? () {}
                      : null,
                  icon: Icon(
                    Icons.phone,
                    color: employees[index].phone != null
                        ? Colors.green
                        : Colors.grey,
                  ),
                ),
                SizedBox(width: 10),
                IconButton(
                  onPressed: employees[index].email != null
                      ? () {}
                      : null,
                  icon: Icon(
                    Icons.email,
                    color: employees[index].email != null
                        ? Colors.blue
                        : Colors.grey,
                  ),
                ),
              ],)
            ],
          ),
        ),
      ),
      itemCount: employees.length,
    );
  }
}
