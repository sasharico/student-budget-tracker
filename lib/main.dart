import 'package:flutter/material.dart';
import 'homepagelayout.dart'; 

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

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
