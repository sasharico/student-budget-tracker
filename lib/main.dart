import 'package:flutter/material.dart';
import 'homepagelayout.dart'; 
import 'package:student_budget_tracker/categoryview.dart';
import 'settingspage.dart'; 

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
      home: HomePage(),  
      debugShowCheckedModeBanner: false,  
    );
  }
}
