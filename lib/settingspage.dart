import 'package:flutter/material.dart';

class SettingsPage extends StatelessWidget {
  final Function onTabTapped;

  const SettingsPage({Key? key, required this.onTabTapped}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Settings"),
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            onTabTapped(); // You can call the function here
          },
          child: Text('Go Back'),
        ),
      ),
    );
  }
}
