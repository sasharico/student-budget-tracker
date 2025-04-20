import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'settingspage.dart';
import 'categoryview.dart';
import 'addcategory.dart';
import 'dining/diningbalance.dart';
import 'dining/diningbalancepage.dart';

// Modern Color Palette
const Color primaryColor = Color(0xFF2D2F41); // Dark bluish-gray
const Color secondaryColor = Color(0xFF6C63FF); // Violet-blue
const Color accentColor = Color(0xFFFFC75F); // Soft yellow
const Color dangerColor = Color(0xFFFF6F61); // Coral red

TextStyle header = TextStyle(
  fontSize: 26,
  color: Colors.white,
);

TextStyle heading = TextStyle(
  fontSize: 20,
  fontWeight: FontWeight.bold,
  color: Colors.black,
);

TextStyle subheadingStyle = TextStyle(
  fontSize: 20,
  fontWeight: FontWeight.w600,
  color: secondaryColor,
);

TextStyle categoryTextStyle = TextStyle(
  fontSize: 16,
  color: Colors.black87,
);

TextStyle buttonTextStyle = TextStyle(
  fontSize: 16,
  fontWeight: FontWeight.bold,
  color: Colors.white,
);

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<String> categories = ['Food', 'Transport', 'Entertainment', 'Bills'];

  void addCustomCategory(String category) {
    setState(() {
      categories.add(category);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Home', style: header),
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
              Text('Welcome to Budget Dragon!', style: heading),
              SizedBox(height: 20),
              Text('Select Expense Category', style: subheadingStyle),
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
              Text('Expense Categories', style: subheadingStyle),
              SizedBox(height: 10),
              categoryLabel('Food', 40.0),
              categoryLabel('Transport', 25.0),
              categoryLabel('Entertainment', 20.0),
              categoryLabel('Bills', 15.0),
              SizedBox(height: 20),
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
              SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {
                  _showAddIncomeDialog(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: accentColor,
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

  Widget categoryLabel(String category, double amount) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Text(category, style: categoryTextStyle),
          Text('\$${amount.toStringAsFixed(2)}', style: categoryTextStyle),
        ],
      ),
    );
  }

  List<PieChartSectionData> showingSections() {
    return [
      PieChartSectionData(
        value: 40,
        color: secondaryColor,
        title: 'Food',
        radius: 60,
        titleStyle: TextStyle(
            fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
      ),
      PieChartSectionData(
        value: 25,
        color: primaryColor,
        title: 'Transport',
        radius: 60,
        titleStyle: TextStyle(
            fontSize: 12, fontWeight: FontWeight.bold, color: Colors.white),
      ),
      PieChartSectionData(
        value: 20,
        color: accentColor,
        title: 'Entertainment',
        radius: 60,
        titleStyle: TextStyle(
            fontSize: 13.5, fontWeight: FontWeight.bold, color: Colors.white),
      ),
      PieChartSectionData(
        value: 15,
        color: dangerColor,
        title: 'Bills',
        radius: 60,
        titleStyle: TextStyle(
            fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
      ),
    ];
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
              DropdownButtonFormField<String>(
                decoration: InputDecoration(labelText: 'Category'),
                value: selectedCategory,
                items: categories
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
}

class CategoryDropdown extends StatefulWidget {
  final List<String> categories;
  final Function(String) onCategoryAdded;

  const CategoryDropdown({
    super.key,
    required this.categories,
    required this.onCategoryAdded,
  });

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

          // Show popup dialog when a category is selected
          showDialog(
            context: context,
            builder: (BuildContext context) {
              return AlertDialog(
                title: Text(newValue!), // Show selected category name
                content: Text(
                    'You selected "$newValue" as your category. Below are your expenses in this category:'), // Optional message
                actions: [
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: Text('OK'),
                  ),
                ],
              );
            },
          );
        }
      },
      items: [
        ...widget.categories.map((String value) {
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
                  widget.onCategoryAdded(newCategory);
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
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [primaryColor, secondaryColor],
              ),
            ),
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
          ListTile(
            leading: Icon(Icons.add),
            title: Text('Add Category'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => AddCategoryPage(
                    onCategoryAdded: () {},
                  ),
                ),
              );
            },
          ),
          ListTile(
            // SASHA'S CODE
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
