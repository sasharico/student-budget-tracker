import 'package:flutter/material.dart';
import 'database_helper.dart';

class AddCategoryPage extends StatefulWidget {
  final Function onCategoryAdded;

  const AddCategoryPage({super.key, required this.onCategoryAdded});

  @override
  _AddCategoryPageState createState() => _AddCategoryPageState();
}

class _AddCategoryPageState extends State<AddCategoryPage> {
  final _categoryController = TextEditingController();

  void _saveCategory() async {
    final categoryName = _categoryController.text;
    if (categoryName.isNotEmpty) {
      await DatabaseHelper.instance.addCategory(categoryName);
      widget.onCategoryAdded(); // Reload categories in HomePage
      Navigator.pop(context);  // Go back after saving the category
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Add Category"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _categoryController,
              decoration: InputDecoration(labelText: 'Category Name'),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: _saveCategory,
              child: Text("Save Category"),
            ),
          ],
        ),
      ),
    );
  }
}

