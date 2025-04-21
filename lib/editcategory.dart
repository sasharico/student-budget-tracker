// File: editcategory.dart
// This file defines the EditCategoryPage, a UI screen that allows users to edit a list of category names.
// Users can rename or delete categories, and upon saving, the changes are passed back to the parent widget.

import 'package:flutter/material.dart';

// Main widget for the edit category page
class EditCategoryPage extends StatefulWidget {
  // The current list of categories passed from the parent widget
  final List<String> categories;

  // Callback function that sends updated categories back to the parent
  final Function(List<String>) onCategoriesUpdated;

  // Constructor that takes the initial categories and a callback for when categories are updated
  const EditCategoryPage({
    super.key,
    required this.categories,
    required this.onCategoriesUpdated,
  });

  @override
  _EditCategoryPageState createState() => _EditCategoryPageState();
}

// State class that manages local changes to the category list
class _EditCategoryPageState extends State<EditCategoryPage> {
  // Local copy of the category list to allow editing without mutating the original data directly
  late List<String> _localCategories;

  // Initializes the local list from the widget's provided categories
  @override
  void initState() {
    super.initState();
    _localCategories = List.from(widget.categories); // Deep copy for safe editing
  }

  // Function to rename a category at a specific index
  void _renameCategory(int index) {
    String updatedName = _localCategories[index]; // Current category name as default input

    // Opens a dialog prompting the user to enter a new name for the category
    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: Text('Rename Category'),
          content: TextField(
            decoration: InputDecoration(labelText: 'New Name'),
            controller: TextEditingController(text: updatedName), // Pre-fills with current name
            onChanged: (value) {
              updatedName = value; // Updates the local variable with user input
            },
          ),
          actions: [
            // Cancel button dismisses the dialog without saving changes
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text('Cancel'),
            ),
            // Save button updates the category name and closes the dialog
            TextButton(
              onPressed: () {
                if (updatedName.isNotEmpty) {
                  setState(() {
                    _localCategories[index] = updatedName; // Rename the category
                  });
                  Navigator.pop(ctx); // Close the dialog
                }
              },
              child: Text('Save'),
            ),
          ],
        );
      },
    );
  }

  // Function to delete a category after user confirmation
  void _deleteCategory(int index) {
    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: Text('Delete Category'),
          content: Text('Are you sure you want to delete "${_localCategories[index]}"?'),
          actions: [
            // Cancel button cancels deletion
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text('Cancel'),
            ),
            // Confirm delete button removes the category from the list
            TextButton(
              onPressed: () {
                setState(() {
                  _localCategories.removeAt(index); // Delete category
                });
                Navigator.pop(ctx); // Close dialog
              },
              child: Text('Delete'),
            ),
          ],
        );
      },
    );
  }

  // Function to save changes and pass updated categories to parent widget
  void _saveChanges() {
    widget.onCategoriesUpdated(_localCategories); // Call the callback with updated list
    Navigator.pop(context); // Close the editing page
  }

  // Builds the main UI of the edit category screen
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Edit Categories'),
        backgroundColor: Color(0xFF4C7CFF), // Custom app bar color
        actions: [
          // Save icon button in the app bar to save changes
          IconButton(
            icon: Icon(Icons.save),
            onPressed: _saveChanges,
          )
        ],
      ),
      body: ListView.builder(
        itemCount: _localCategories.length, // Number of category items
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(_localCategories[index]), // Display category name
            trailing: Row(
              mainAxisSize: MainAxisSize.min, // Ensure row doesn't take up full width
              children: [
                // Edit button triggers rename function
                IconButton(
                  icon: Icon(Icons.edit),
                  onPressed: () => _renameCategory(index),
                ),
                // Delete button triggers delete confirmation dialog
                IconButton(
                  icon: Icon(Icons.delete),
                  onPressed: () => _deleteCategory(index),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

