import 'package:banha_flutter3/data/data_source.dart';
import 'package:flutter/material.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  Set<String> selectedOptions = {};
  bool isMuted = false;
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            SegmentedButton(
              emptySelectionAllowed: true,
              multiSelectionEnabled: true,
              onSelectionChanged: (set) {
                setState(() {
                  selectedOptions = set;
                });
              },
              segments: options
                  .map((e) => ButtonSegment(value: e, label: Text(e)))
                  .toList(),
              selected: selectedOptions,
            ),
            Divider(),
            SwitchListTile(
              value: isMuted,
              title: Text('Moute Notification'),
              onChanged: (value) {
                setState(() {
                  isMuted = value;
                });
              },
            ),
            Divider(),
            ToggleButtons(
              isSelected: [
                selectedIndex == 0,
                selectedIndex == 1,
                selectedIndex == 2,
              ],
              onPressed: (index) {
                setState(() {
                  selectedIndex = index;
                });
              },
              children: optionsIcons.map((e) => Icon(e)).toList(),
            ),
            Divider(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),maximumSize: Size(double.infinity, 50),
                  fixedSize:  Size(double.infinity, 50),
                  minimumSize: Size(double.infinity, 50),
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white

                ),
                child: Text('Submit'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
