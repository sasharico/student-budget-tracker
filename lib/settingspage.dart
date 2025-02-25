import 'package:flutter/material.dart';

class SettingsPage extends StatelessWidget {
  final Function onTabTapped;

  const SettingsPage({super.key, required this.onTabTapped});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Settings"),
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            onTabTapped(); 
          },
          child: Text('Go Back'),
        ),
      ),
    );
  }
}
