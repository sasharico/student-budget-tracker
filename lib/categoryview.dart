import 'package:flutter/material.dart';

class CategoryView extends StatelessWidget {
  const CategoryView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Category View"),
      ),
      body: Center(
        child: Text("This is the Category View Page!"),
      ),
    );
  }
}
