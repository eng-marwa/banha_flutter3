import 'package:banha_flutter3/employee.dart';
import 'package:banha_flutter3/extensions/context_extension.dart';
import 'package:banha_flutter3/extensions/string_extension.dart';
import 'package:banha_flutter3/utils/snack_bar_type.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'data/data_source.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.separated(
        itemBuilder: (context, index) => ListTile(
          onTap: () => context.showSnackBar(
            'You clicked ${employees[index].name}',
            actionLabel: 'View Details',
            onActionPressed: () => _showDetails(context, employees[index]),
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
                onPressed: employees[index].phone != null
                    ? () => _callEmployee(employees[index].phone!, context)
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
                    ? () => _sendEmail(employees[index].email, context)
                    : null,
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
      ),
    );
  }

  void _showDetails(BuildContext context, Employee employee) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Stack(
            children: [
              Container(
                width: double.infinity,
                color: Colors.white,
                padding: EdgeInsets.symmetric(vertical: 170, horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    employee.email != null
                        ? Text('Email: ${employee.email}')
                        : SizedBox(),
                    SizedBox(height: 10),
                    employee.phone != null
                        ? Text('Phone: ${employee.phone}')
                        : SizedBox(),
                    SizedBox(height: 10),
                    Text('${employee.bio}'),
                  ],
                ),
              ),
              Container(
                alignment: Alignment.center,
                width: double.infinity,
                height: 100,
                color: Colors.indigo[900],
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(employee.name, style: TextStyle(color: Colors.white)),
                    Text(
                      employee.position,
                      style: TextStyle(color: Colors.white),
                    ),
                  ],
                ),
              ),
              Positioned(
                top: 50,
                left: 20,
                child: CircleAvatar(
                  radius: 45,
                  backgroundImage: employee.image != null
                      ? NetworkImage(employee.image!)
                      : null,
                  child: employee.image == null
                      ? Text(employee.name.getLeadingLetters())
                      : null,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> _callEmployee(String phone, BuildContext context) async {
    try {
      Uri uri = Uri.parse('tel:$phone');
      bool b = await canLaunchUrl(uri);
      if (b) {
        await launchUrl(uri);
      } else {
        if (context.mounted) {
          context.showSnackBar(
            'Cannot make a call to $phone',
            type: SnackBarType.error,
          );
        }
      }
    } catch (e) {
      if (context.mounted) {
        context.showSnackBar(e.toString(), type: SnackBarType.error);
      }
    }
  }

  Future<void> _sendEmail(String? email, BuildContext context) async {
    try {
      Uri uri = Uri.parse('mailto:$email');
      bool b = await canLaunchUrl(uri);
      if (b) {
        await launchUrl(uri);
      } else {
        if (context.mounted) {
          context.showSnackBar(
            'Cannot send email to $email',
            type: SnackBarType.error,
          );
        }
      }
    } catch (e) {
      if (context.mounted) {
        context.showSnackBar(e.toString(), type: SnackBarType.error);
      }
    }
  }
}
