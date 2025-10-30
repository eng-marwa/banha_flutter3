import 'package:banha_flutter3/data/data_source.dart';
import 'package:banha_flutter3/extensions/context_extension.dart';
import 'package:banha_flutter3/extensions/string_extension.dart';
import 'package:flutter/material.dart';

class EmpList extends StatefulWidget {
  const EmpList({super.key});

  @override
  State<EmpList> createState() => _EmpListState();
}

class _EmpListState extends State<EmpList> {
  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemBuilder: (context, index) => ListTile(
        onTap: () => context.showSnackBar(
          'You clicked ${employees[index].name}',
          actionLabel: 'View Details',
          onActionPressed: () {},
        ),
        title: Text(employees[index].name),
        subtitle: Text(employees[index].position),
        leading: CircleAvatar(
          radius: 40,
          backgroundImage: employees[index].image != null
              ? NetworkImage(employees[index].image!)
              : null,
          child: employees[index].image == null
              ? Text(employees[index].name.getLeadingLetters())
              : null,
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              onPressed: employees[index].phone != null ? () {} : null,
              icon: Icon(
                Icons.phone,
                color: employees[index].phone != null
                    ? Colors.green
                    : Colors.grey,
              ),
            ),
            SizedBox(width: 10),
            IconButton(
              onPressed: employees[index].email != null ? () {} : null,
              icon: Icon(
                Icons.email,
                color: employees[index].email != null
                    ? Colors.blue
                    : Colors.grey,
              ),
            ),
          ],
        ),
      ),
      separatorBuilder: (context, index) =>
          Divider(color: Colors.grey[200], indent: 30, endIndent: 30),
      itemCount: employees.length,
    );
  }
}
