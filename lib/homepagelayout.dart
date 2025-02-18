import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart'; // To render the pie chart
import 'categoryview.dart'; // Import the Category View Page
import 'settingspage.dart'; // Import the Settings Page

// Define the colors for the app
const Color primaryColor = Color(0xFF4C7CFF); // Blue
const Color secondaryColor = Color(0xFF37BFB4); // Green
const Color accentColor = Color(0xFFFF7043); // Orange
const Color dangerColor = Color(0xFFEF5350); // Red

// Define text styles
TextStyle headingStyle = TextStyle(
  fontSize: 24,
  fontWeight: FontWeight.bold,
  color: primaryColor,
);

TextStyle subheadingStyle = TextStyle(
  fontSize: 18,
  fontWeight: FontWeight.bold,
  color: primaryColor,
);

TextStyle categoryTextStyle = TextStyle(
  fontSize: 16,
  color: Colors.black,
);

TextStyle buttonTextStyle = TextStyle(
  fontSize: 16,
  fontWeight: FontWeight.w500,
  color: Colors.white,
);

class HomePage extends StatelessWidget {
  // List of categories
  final List<String> categories = [
    'Food',
    'Transport',
    'Entertainment',
    'Bills'
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Budget Dragon'),
        centerTitle: true,
        backgroundColor: primaryColor,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              // Title Section
              Text(
                'Welcome to Budget Dragon!',
                style: headingStyle,
              ),
              SizedBox(height: 20),

              // Dropdown for category selection
              Text(
                'Select Expense Category',
                style: subheadingStyle,
              ),
              SizedBox(height: 10),

              // Dropdown button for category selection using CategoryDropdown widget
              CategoryDropdown(categories: categories),

              // Pie Chart Section
              Container(
                height: 250,
                child: PieChart(
                  PieChartData(
                    sections: showingSections(),
                    borderData: FlBorderData(show: false),
                    sectionsSpace: 4,
                    centerSpaceRadius: 50,
                  ),
                ),
              ),
              SizedBox(height: 20),

              // Expense Categories Section
              Text(
                'Expense Categories',
                style: subheadingStyle,
              ),
              SizedBox(height: 10),
              categoryLabel('Food', 40.0),
              categoryLabel('Transport', 25.0),
              categoryLabel('Entertainment', 20.0),
              categoryLabel('Bills', 15.0),
              SizedBox(height: 20),

              // Button to Add New Expense
              ElevatedButton(
                onPressed: () {
                  _showAddExpenseDialog(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: secondaryColor,
                  padding:
                      EdgeInsets.symmetric(vertical: 12.0, horizontal: 30.0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30.0),
                  ),
                ),
                child: Text('Add New Expense', style: buttonTextStyle),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Method to return category label and value
  Widget categoryLabel(String category, double amount) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Text(
            category,
            style: categoryTextStyle,
          ),
          Text(
            '\$${amount.toStringAsFixed(2)}',
            style: categoryTextStyle,
          ),
        ],
      ),
    );
  }

  // Method to create pie chart sections
  List<PieChartSectionData> showingSections() {
    return [
      PieChartSectionData(
        value: 40,
        color: primaryColor, // Blue color for Food
        title: 'Food',
        radius: 50,
        titleStyle: TextStyle(fontSize: 16, color: Colors.white),
      ),
      PieChartSectionData(
        value: 25,
        color: secondaryColor, // Green color for Transport
        title: 'Transport',
        radius: 50,
        titleStyle: TextStyle(fontSize: 16, color: Colors.white),
      ),
      PieChartSectionData(
        value: 20,
        color: accentColor, // Orange color for Entertainment
        title: 'Entertainment',
        radius: 50,
        titleStyle: TextStyle(fontSize: 16, color: Colors.white),
      ),
      PieChartSectionData(
        value: 15,
        color: dangerColor, // Red color for Bills
        title: 'Bills',
        radius: 50,
        titleStyle: TextStyle(fontSize: 16, color: Colors.white),
      ),
    ];
  }
}

// Shows a dialog for adding a new expense
void _showAddExpenseDialog(BuildContext context) {
  String? selectedCategory;
  double? amount;

  showDialog(
    context: context,
    builder: (ctx) {
      return AlertDialog(
        title: Text('Add New Expense'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            DropdownButtonFormField<String>(
              decoration: InputDecoration(labelText: 'Category'),
              value: selectedCategory,
              items: ['Food', 'Entertainment', 'Transport', 'Bills']
                  .map((category) => DropdownMenuItem(
                        value: category,
                        child: Text(category),
                      ))
                  .toList(),
              onChanged: (value) {
                selectedCategory = value;
              },
            ),
            TextField(
              decoration: InputDecoration(labelText: 'Amount'),
              keyboardType: TextInputType.number,
              onChanged: (value) {
                amount = double.tryParse(value);
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              if (selectedCategory != null && amount != null) {
                // Replace this with your storage logic if needed.
                print(
                    'Expense Added: Category: $selectedCategory, Amount: $amount');
                Navigator.pop(context);
              } else {
                // Optionally, handle validation errors here.
              }
            },
            child: Text('Save'),
          ),
        ],
      );
    },
  );
}

// The CategoryDropdown widget allows selecting a category from a list.
class CategoryDropdown extends StatefulWidget {
  final List<String> categories;

  const CategoryDropdown({Key? key, required this.categories})
      : super(key: key);

  @override
  _CategoryDropdownState createState() => _CategoryDropdownState();
}

class _CategoryDropdownState extends State<CategoryDropdown> {
  String? _selectedCategory;

  @override
  Widget build(BuildContext context) {
    return DropdownButton<String>(
      value: _selectedCategory,
      hint: Text('Select a Category'),
      isExpanded: true,
      onChanged: (String? newValue) {
        setState(() {
          _selectedCategory = newValue;
        });
      },
      items: widget.categories.map<DropdownMenuItem<String>>((String value) {
        return DropdownMenuItem<String>(
          value: value,
          child: Text(value),
        );
      }).toList(),
    );
  }
}
