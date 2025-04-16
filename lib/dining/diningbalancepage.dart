import 'package:flutter/material.dart';
import 'diningbalance.dart';

const Color primaryColor = Color(0xFF2D2F41); // Dark bluish-gray

TextStyle headingStyle = TextStyle(
  fontSize: 26,
  color: Colors.white,
);

class DiningBalancePage extends StatefulWidget {
  const DiningBalancePage({super.key});

  @override
  State<DiningBalancePage> createState() => _DiningBalancePageState();
}

class _DiningBalancePageState extends State<DiningBalancePage> {
  DiningBalance balance = DiningBalance(
    diningDollars: 0.0,
    dragonDollars: 0.0,
    mealSwipesLeftToday: 3,
    guestSwipes: 2,
  );

  void _showEditDialog(String title, double currentValue, Function(double) onSave) {
    final controller = TextEditingController(text: currentValue.toString());
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text('Edit $title'),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.numberWithOptions(decimal: true),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          TextButton(
            onPressed: () {
              onSave(double.tryParse(controller.text) ?? currentValue);
              Navigator.pop(context);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _showIntEditDialog(String title, int currentValue, Function(int) onSave) {
    final controller = TextEditingController(text: currentValue.toString());
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text('Edit $title'),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          TextButton(
            onPressed: () {
              onSave(int.tryParse(controller.text) ?? currentValue);
              Navigator.pop(context);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  Widget _buildTile(String title, String value, VoidCallback onEdit) {
    return ListTile(
      title: Text(title),
      subtitle: Text(value),
      trailing: IconButton(
        icon: const Icon(Icons.edit),
        onPressed: onEdit,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: Text("Dining Balances", style: headingStyle),
          backgroundColor: primaryColor,
      ),
      body: ListView(
        children: [
          _buildTile(
            "Dining Dollars",
            "\$${balance.diningDollars.toStringAsFixed(2)}",
                () => _showEditDialog("Dining Dollars", balance.diningDollars, (val) {
              setState(() => balance.diningDollars = val);
            }),
          ),
          _buildTile(
            "Dragon Dollars",
            "\$${balance.dragonDollars.toStringAsFixed(2)}",
                () => _showEditDialog("Dragon Dollars", balance.dragonDollars, (val) {
              setState(() => balance.dragonDollars = val);
            }),
          ),
          _buildTile(
            "Meal Swipes Left Today",
            balance.mealSwipesLeftToday.toString(),
                () => _showIntEditDialog("Meal Swipes", balance.mealSwipesLeftToday, (val) {
              setState(() => balance.mealSwipesLeftToday = val);
            }),
          ),
          _buildTile(
            "Guest Swipes",
            balance.guestSwipes.toString(),
                () => _showIntEditDialog("Guest Swipes", balance.guestSwipes, (val) {
              setState(() => balance.guestSwipes = val);
            }),
          ),
        ],
      ),
    );
  }
}
