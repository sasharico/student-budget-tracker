import 'package:flutter/material.dart';
import 'homepagelayout.dart'; // Home page widget
import 'package:student_budget_tracker/categoryview.dart';
import 'settingspage.dart'; // Import the Settings Page

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Budget Dragon',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: HomePage(),  // This sets HomePage as the first screen.
      debugShowCheckedModeBanner: false,  // Removes the debug banner
    );
  }
}
