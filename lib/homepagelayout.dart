import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';

import 'settingspage.dart';
import 'categoryview.dart';
import 'addcategory.dart';
import 'dining/diningbalancepage.dart';
import 'studentdiscountpage.dart';
import 'tuitionreminderpage.dart';
import 'scholarshipaidpage.dart';


// Colors
const Color primaryColor = Color(0xFF2D2F41);
const Color secondaryColor = Color(0xFF6C63FF);
const Color accentColor = Color(0xFFFFC75F);
const Color dangerColor = Color(0xFFFF6F61);

TextStyle header = TextStyle(fontSize: 26, color: Colors.white);
TextStyle heading = TextStyle(fontSize: 22, fontWeight: FontWeight.bold);
TextStyle subheadingStyle = TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: secondaryColor);
TextStyle buttonTextStyle = TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white);

// Model for a paycheck
class Paycheck {
  final DateTime date;
  final double amount;
  Paycheck(this.date, this.amount);
}

// Model for expenses
class Expense {
  final String category;
  final double amount;

  Expense(this.category, this.amount);
}

class HomePage extends StatefulWidget {
  final VoidCallback onToggleTheme;

  const HomePage({super.key, required this.onToggleTheme});

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<String> categories = ['Food', 'Transport', 'Entertainment', 'Bills'];
  bool isCoopModeEnabled = false;
  List<Paycheck> paychecks = [];
  List<Expense> expenses = [];

  void addCustomCategory(String category) {
    setState(() {
      categories.add(category);
    });
  }

  void toggleCoopMode(bool value) {
    setState(() {
      isCoopModeEnabled = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final monthName = DateFormat('MMMM').format(now);

    // Filter and SORT paychecks for current month
    final monthlyPaychecks = paychecks
        .where((p) => p.date.year == now.year && p.date.month == now.month)
        .toList()
    // sort in place by DateTime
      ..sort((a, b) => a.date.compareTo(b.date));

// Now map to spots in date order
    final spots = monthlyPaychecks
        .map((p) => FlSpot(p.date.day.toDouble(), p.amount))
        .toList();

    // Determine dynamic Y-axis range
    final maxAmount = monthlyPaychecks.isNotEmpty
        ? monthlyPaychecks.map((p) => p.amount).reduce((a, b) => a > b ? a : b)
        : 0.0;
    final yMax = maxAmount * 1.2 + 10; // add 20% headroom
    final step = (yMax / 4).ceilToDouble();

    return Scaffold(
      appBar: AppBar(
        title: Text('Home', style: header),
        centerTitle: true,
        backgroundColor: primaryColor,
        actions: [
          IconButton(
            icon: Icon(Icons.brightness_6),
            onPressed: widget.onToggleTheme,
          ),
        ],
      ),
      drawer: AppNavigationDrawer(
        coopModeStatus: isCoopModeEnabled,
        onToggleCoopMode: toggleCoopMode,
      ),
      body: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          physics: AlwaysScrollableScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              // Welcome / Co-op toggle card
              Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15)),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Welcome to Budget Dragon!', style: heading),
                      SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              isCoopModeEnabled
                                  ? 'Tracking income and saving for your academic term!'
                                  : 'Tracking expenses for your academic term!',
                              style: TextStyle(fontSize: 16),
                            ),
                          ),
                          Switch(
                            value: isCoopModeEnabled,
                            onChanged: toggleCoopMode,
                            activeColor: secondaryColor,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 20),

              // —— EXPENSES SECTION (always shown) ——
              Text('Expenses Overview', style: subheadingStyle),
              SizedBox(height: 10),

              Card(
                elevation: 4,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SizedBox(
                    height: 220,
                    child: Builder(
                      builder: (context) {
                        // Group expenses by category and sum
                        Map<String, double> categoryTotals = {};
                        for (var expense in expenses) {
                          categoryTotals[expense.category] =
                              (categoryTotals[expense.category] ?? 0) + expense.amount;
                        }

                        if (categoryTotals.isEmpty) {
                          return Center(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  vertical: 32.0),
                            ),
                          );
                        }

                        // Build dynamic bar groups
                        final List<BarChartGroupData> dynamicBarGroups = [];
                        int x = 0;
                        categoryTotals.forEach((category, total) {
                          dynamicBarGroups.add(
                            BarChartGroupData(x: x, barRods: [
                              BarChartRodData(
                                toY: total,
                                color: secondaryColor,
                                borderRadius: BorderRadius.circular(6),
                              ),
                            ]),
                          );
                          x++;
                        });

                        // Determine max Y dynamically
                        double maxY = 0;
                        if (categoryTotals.isNotEmpty) {
                          maxY = categoryTotals.values.reduce((a, b) => a > b ? a : b);
                          maxY = (maxY * 1.2).ceilToDouble(); // Add 20% headroom
                        }

                        // Calculate step for Y labels
                        double step = (maxY / 4).ceilToDouble().clamp(1.0, double.infinity);

                        return BarChart(
                          BarChartData(
                            maxY: maxY == 0 ? 100 : maxY,
                            barTouchData: BarTouchData(enabled: false),
                            gridData: FlGridData(
                              show: true,
                              drawVerticalLine: false,
                            ),
                            borderData: FlBorderData(show: false),
                            titlesData: FlTitlesData(
                              leftTitles: AxisTitles(
                                axisNameWidget: Text(
                                  'Amount (\$)',
                                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                                ),
                                axisNameSize: 28,
                                sideTitles: SideTitles(
                                  showTitles: true,
                                  interval: step,
                                  reservedSize: 40,
                                  getTitlesWidget: (value, meta) {
                                    if (value == maxY) return Container();
                                    return Text('\$${value.toInt()}');
                                  },
                                ),
                              ),
                              bottomTitles: AxisTitles(
                                sideTitles: SideTitles(
                                  showTitles: true,
                                  reservedSize: 32,
                                  getTitlesWidget: (value, meta) {
                                    final index = value.toInt();
                                    if (index < categoryTotals.length) {
                                      return Text(
                                        categoryTotals.keys.elementAt(index),
                                        style: TextStyle(
                                          fontSize: 10.5,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.black,
                                        ),
                                      );
                                    }
                                    return Text('');
                                  },
                                ),
                              ),
                              topTitles:
                              AxisTitles(sideTitles: SideTitles(showTitles: false)),
                              rightTitles:
                              AxisTitles(sideTitles: SideTitles(showTitles: false)),
                            ),
                            barGroups: dynamicBarGroups,
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
              SizedBox(height: 30),
              ElevatedButton(
                onPressed: () => _showAddExpenseDialog(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: secondaryColor,
                  padding:
                  EdgeInsets.symmetric(vertical: 14.0, horizontal: 30.0),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30.0)),
                  elevation: 6,
                ),
                child: Text('Add New Expense', style: buttonTextStyle),
              ),
              SizedBox(height: 10),

              // —— INCOME SECTION (only when coop mode is on) ——
              if (isCoopModeEnabled) ...[
                SizedBox(height: 20),
                Text('Income Overview for $monthName', style: subheadingStyle),
                SizedBox(height: 10),
                Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15)),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SizedBox(
                      height: 220,
                      child: LineChart(
                        LineChartData(
                          minY: 0,
                          maxY: yMax,
                          lineTouchData: LineTouchData(enabled: false),
                          gridData: FlGridData(
                            show: true,
                            drawVerticalLine: false,
                            getDrawingHorizontalLine: (value) {
                              if (value == yMax) return FlLine(color: Colors.transparent);
                              return FlLine(strokeWidth: 1);
                            },
                          ),
                          borderData: FlBorderData(show: false),
                          titlesData: FlTitlesData(
                            topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                            rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                            bottomTitles: AxisTitles(
                              axisNameWidget: Text(
                                'Day of Month',
                                style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                              ),
                              axisNameSize: 16,
                              sideTitles: SideTitles(
                                showTitles: true,
                                interval: 1,
                                reservedSize: 32,
                                getTitlesWidget: (value, meta) =>
                                    Text(value.toInt().toString()),
                              ),
                            ),
                            leftTitles: AxisTitles(
                              axisNameWidget: Text(
                                'Amount (\$)',
                                style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                              ),
                              axisNameSize: 16,
                              sideTitles: SideTitles(
                                showTitles: true,
                                interval: step,
                                reservedSize: 40,
                                getTitlesWidget: (value, meta) {
                                  if (value == yMax) return Container();
                                  return Text('\$${value.toInt()}');
                                },
                              ),
                            ),
                          ),
                          lineBarsData: [
                            LineChartBarData(
                              spots: spots,
                              isCurved: false,
                              dotData: FlDotData(show: true),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 30),
                ElevatedButton(
                  onPressed: () => _showAddIncomeDialog(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: accentColor,
                    padding:
                    EdgeInsets.symmetric(vertical: 14.0, horizontal: 30.0),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30.0)),
                    elevation: 6,
                  ),
                  child: Text('Add Income', style: buttonTextStyle),
                ),
              ],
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
              DropdownButtonFormField<String>(
                decoration: InputDecoration(labelText: 'Category'),
                value: selectedCategory,
                items: categories
                    .map((category) =>
                    DropdownMenuItem(value: category, child: Text(category)))
                    .toList(),
                onChanged: (value) => selectedCategory = value,
              ),
              TextField(
                decoration: InputDecoration(labelText: 'Amount'),
                keyboardType: TextInputType.number,
                onChanged: (value) => amount = double.tryParse(value),
              ),
            ],
          ),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text('Cancel')),
            TextButton(
              onPressed: () {
                if (selectedCategory == null) {
                  showDialog(
                    context: context,
                    builder: (ctx) => AlertDialog(
                      title: Text('Missing Category'),
                      content: Text('Please select a category before saving.'),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(ctx),
                          child: Text('OK'),
                        ),
                      ],
                    ),
                  );
                } else if (amount == null) {
                  showDialog(
                    context: context,
                    builder: (ctx) => AlertDialog(
                      title: Text('Missing Amount'),
                      content: Text('Please enter a valid amount.'),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(ctx),
                          child: Text('OK'),
                        ),
                      ],
                    ),
                  );
                } else {
                  setState(() {
                    expenses.add(Expense(selectedCategory!, amount!));
                  });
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
    DateTime selectedDate = DateTime.now();

    showDialog(
      context: context,
      builder: (ctx) {
        // Use StatefulBuilder so we can update the picked date label
        return StatefulBuilder(builder: (ctx, setDialogState) {
          return AlertDialog(
            title: Text('Add Income'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  decoration: InputDecoration(labelText: 'Income Amount'),
                  keyboardType: TextInputType.number,
                  onChanged: (value) => incomeAmount = double.tryParse(value),
                ),
                SizedBox(height: 10),
                TextButton(
                  onPressed: () async {
                    final picked = await showDatePicker(
                      context: ctx,
                      initialDate: selectedDate,
                      firstDate: DateTime.now().subtract(Duration(days: 365 * 5)),
                      lastDate:  DateTime.now().add(Duration(days: 365 * 5)),
                    );
                    if (picked != null) {
                      setDialogState(() {
                        selectedDate = picked;
                      });
                    }
                  },
                  child: Text(
                      'Select Date: ${DateFormat.yMMMd().format(selectedDate)}'),
                ),
                TextField(
                  decoration:
                  InputDecoration(labelText: 'Income Source (optional)'),
                  onChanged: (value) => incomeSource = value,
                ),
              ],
            ),
            actions: [
              TextButton(
                  onPressed: () => Navigator.pop(ctx),
                  child: Text('Cancel')),
              TextButton(
                onPressed: () {
                  if (incomeAmount != null) {
                    // Use outer setState to update the chart
                    this.setState(() {
                      paychecks.add(Paycheck(selectedDate, incomeAmount!));
                    });
                    print(
                        'Income Added: Amount: $incomeAmount, Source: $incomeSource, Date: $selectedDate');
                    Navigator.pop(ctx);
                  }
                },
                child: Text('Save'),
              ),
            ],
          );
        });
      },
    );
  }
}

// CategoryDropdown and AppNavigationDrawer remain unchanged…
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
          showDialog(
            context: context,
            builder: (BuildContext context) {
              return AlertDialog(
                title: Text(newValue!),
                content: Text('You selected "$newValue".'),
                actions: [
                  TextButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: Text('OK'))
                ],
              );
            },
          );
        }
      },
      items: [
        ...widget.categories
            .map((value) =>
            DropdownMenuItem(value: value, child: Text(value)))
            .toList(),
        DropdownMenuItem(
            value: 'Add Custom Category',
            child: Text('Add Custom Category')),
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
            onChanged: (value) => newCategory = value,
          ),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(ctx), child: Text('Cancel')),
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

class AppNavigationDrawer extends StatelessWidget {
  final bool coopModeStatus;
  final ValueChanged<bool> onToggleCoopMode;

  const AppNavigationDrawer({
    Key? key,
    required this.coopModeStatus,
    required this.onToggleCoopMode,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: [primaryColor, secondaryColor]),
            ),
            child: Text(
              'Menu',
              style: TextStyle(color: Colors.white, fontSize: 24),
            ),
          ),
          ListTile(
            leading: Icon(Icons.home),
            title: Text('Home'),
            onTap: () => Navigator.pop(context),
          ),
          ListTile(
            leading: Icon(Icons.category),
            title: Text('Category View'),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => CategoryView()),
            ),
          ),
          ListTile(
            leading: Icon(Icons.add),
            title: Text('Add Category'),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    AddCategoryPage(onCategoryAdded: () {}),
              ),
            ),
          ),
          ListTile(
            leading: Icon(Icons.restaurant_menu),
            title: Text('Dining Balances'),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => DiningBalancePage()),
            ),
          ),
          ListTile(
            leading: Icon(Icons.settings),
            title: Text('Settings'),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => SettingsPage(
                  onToggleCoopMode: onToggleCoopMode,
                  coopModeStatus: coopModeStatus,
                ),
              ),
            ),
          ),
          ListTile(
            leading: Icon(Icons.local_offer),
            title: Text('Student Discounts'),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => StudentDiscountPage()),
            ),
          ),
          ListTile(
            leading: Icon(Icons.school),
            title: Text('Tuition Reminders'),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => TuitionReminderPage()),
            ),
          ),
          ListTile(
            leading: Icon(Icons.monetization_on),
            title: Text('Scholarship & Aid Tracker'),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => ScholarshipAidPage()),
            ),
          ),
        ],
      ),
    );
  }
}
