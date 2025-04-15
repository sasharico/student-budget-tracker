import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'settingspage.dart';
import 'categoryview.dart';
import 'addcategory.dart';
import 'dining/diningbalance.dart';
import 'dining/diningbalancepage.dart';

const Color primaryColor = Color(0xFF4C7CFF);
const Color secondaryColor = Color(0xFF37BFB4);
const Color accentColor = Color(0xFFFF7043);
const Color dangerColor = Color(0xFFEF5350);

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

class HomePage extends StatefulWidget {
  // List of categories
  /*final List<String> categories = const[
    'Food',
    'Transport',
    'Entertainment',
    'Bills'
  ];*/

  const HomePage({super.key});

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<String> categories = const [
    'Food',
    'Transport',
    'Entertainment',
    'Bills'
  ];
  // SASHA'S CODE. Adds the new category to "Select Category" list.
  void addCustomCategory(String category) {
    setState(() {
      categories.add(category);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Home'),
        centerTitle: true,
        backgroundColor: primaryColor,
      ),
      drawer: NavigationDrawer(),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                'Welcome to Budget Dragon!',
                style: headingStyle,
              ),
              SizedBox(height: 20),
              Text(
                'Select Expense Category',
                style: subheadingStyle,
              ),
              SizedBox(height: 10),
              CategoryDropdown(
                categories: categories,
                onCategoryAdded: addCustomCategory,
              ),
              SizedBox(
                height: 250,
                child: PieChart(
                  PieChartData(
                    sections: showingSections(),
                    borderData: FlBorderData(show: false),
                    sectionsSpace: 0,
                    centerSpaceRadius: 40,
                  ),
                ),
              ),
              SizedBox(height: 20),
              Text(
                'Expense Categories',
                style: subheadingStyle,
              ),
              SizedBox(height: 10),
              categoryLabel('Food', 40.0),
              categoryLabel('Transport', 25.0),
              categoryLabel('Entertainment', 20.0),
              categoryLabel('Bills', 15.0),
              SizedBox(height: 20), // custom category box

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
              ElevatedButton(
                onPressed: () {
                  _showAddIncomeDialog(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      primaryColor, // Use a different color for income
                  padding:
                      EdgeInsets.symmetric(vertical: 12.0, horizontal: 30.0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30.0),
                  ),
                ),
                child: Text('Add Income', style: buttonTextStyle),
              ),
            ],
          ),
        ),
      ),
    );
  }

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
              CategoryDropdown(
                categories: categories,
                onCategoryAdded:
                    addCustomCategory, // Pass the same add function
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
                  print(
                      'Expense Added: Category: $selectedCategory, Amount: $amount');
                  Navigator.pop(context);
                }
              },
              child: Text('Save'),
            ),
          ],
        );
      },
    );
  }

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

  List<PieChartSectionData> showingSections() {
    return [
      PieChartSectionData(
        value: 40,
        color: primaryColor,
        title: 'Food',
        radius: 60,
        titleStyle: TextStyle(
            fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black),
      ),
      PieChartSectionData(
        value: 25,
        color: secondaryColor,
        title: 'Transport',
        radius: 60,
        titleStyle: TextStyle(
            fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black),
      ),
      PieChartSectionData(
        value: 20,
        color: accentColor,
        title: 'Entertainment',
        radius: 60,
        titleStyle: TextStyle(
            fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black),
      ),
      PieChartSectionData(
        value: 15,
        color: dangerColor,
        title: 'Bills',
        radius: 60,
        titleStyle: TextStyle(
            fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black),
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

void _showAddIncomeDialog(BuildContext context) {
  double? incomeAmount;
  String? incomeSource;

  showDialog(
    context: context,
    builder: (ctx) {
      return AlertDialog(
        title: Text('Add Income'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              decoration: InputDecoration(labelText: 'Income Amount'),
              keyboardType: TextInputType.number,
              onChanged: (value) {
                incomeAmount = double.tryParse(value);
              },
            ),
            TextField(
              decoration:
                  InputDecoration(labelText: 'Income Source (optional)'),
              onChanged: (value) {
                incomeSource = value;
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
              if (incomeAmount != null) {
                print(
                    'Income Added: Amount: $incomeAmount, Source: $incomeSource');
                Navigator.pop(context);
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
  final Function(String) onCategoryAdded;

  const CategoryDropdown(
      {super.key, required this.categories, required this.onCategoryAdded});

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
        if (newValue == 'Add Custom Category') {
          _showAddCategoryDialog(context);
        } else {
          setState(() {
            _selectedCategory = newValue;
          });
        }
      },
      items: [
        ...widget.categories.map<DropdownMenuItem<String>>((String value) {
          return DropdownMenuItem<String>(
            value: value,
            child: Text(value),
          );
        }).toList(),
        DropdownMenuItem<String>(
          value: 'Add Custom Category',
          child: Text('Add Custom Category'),
        ),
      ],
    );
  }

  // SASHA'S CODE. Allows users to enter a custom name for the new category.
  void _showAddCategoryDialog(BuildContext context) {
    String newCategory = '';

    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: Text('Enter New Category'),
          content: TextField(
            decoration: InputDecoration(labelText: 'Category Name'),
            onChanged: (value) {
              newCategory = value;
            },
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                if (newCategory.isNotEmpty) {
                  widget.onCategoryAdded(newCategory); // Add the new category
                  Navigator.pop(ctx);
                }
              },
              child: Text('Add'),
            ),
          ],
        );
      },
    );
  }
}

class NavigationDrawer extends StatelessWidget {
  const NavigationDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: <Widget>[
          DrawerHeader(
            decoration: BoxDecoration(color: Color(0xFF4C7CFF)),
            child: Text(
              'Menu',
              style: TextStyle(color: Colors.white, fontSize: 24),
            ),
          ),
          ListTile(
            leading: Icon(Icons.home),
            title: Text('Home'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => HomePage()),
              );
            },
          ),
          ListTile(
            leading: Icon(Icons.category),
            title: Text('Category View'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => CategoryView()),
              );
            },
          ),
          // SASHA'S CODE. Adds a separate page from the navigation bar for users to manage their expense categories.
          ListTile(
            leading: Icon(Icons.add),
            title: Text('Add Category'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => AddCategoryPage( // navigates users to new page
                    onCategoryAdded: () {
                    },
                  ),
                ),
              );
            },
          ),
          ListTile(
            leading: Icon(Icons.restaurant_menu),
            title: Text('Dining Balances'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const DiningBalancePage(),
                ),
              );
            },
          ),
          ListTile(
            leading: Icon(Icons.settings),
            title: Text('Settings'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => SettingsPage(
                    onTabTapped: () {
                      Navigator.pop(context);
                    },
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
