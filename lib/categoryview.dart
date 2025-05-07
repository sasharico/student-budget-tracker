import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CategoryView extends StatefulWidget {
  const CategoryView({super.key});

  @override
  State<CategoryView> createState() => _CategoryViewState();
}

class _CategoryViewState extends State<CategoryView> {
  static const _prefsKeyInitialized = 'categories_initialized';
  static const _prefsKeyList        = 'categories_list';

  static const List<String> _defaultCategories = [
    'Food',
    'Dining Out',
    'Books & Supplies',
    'Transportation',
    'Entertainment',
    'Bills',
  ];

  final _controller = TextEditingController();
  List<String> _categories = [];
  final Map<String, double> _progress = {};

  @override
  void initState() {
    super.initState();
    _loadCategories();
  }

  Future<void> _loadCategories() async {
    final prefs = await SharedPreferences.getInstance();
    final initialized = prefs.getBool(_prefsKeyInitialized) ?? false;
    final saved = prefs.getStringList(_prefsKeyList) ?? [];

    if (!initialized || saved.isEmpty) {
      await prefs.setStringList(_prefsKeyList, _defaultCategories);
      await prefs.setBool(_prefsKeyInitialized, true);
      _categories = List.from(_defaultCategories);
    } else {
      _categories = saved;
    }

    for (var cat in _categories) {
      _progress.putIfAbsent(cat, () => 0.0);
    }

    setState(() {});
  }

  Future<void> _addCategory(String name) async {
    final trimmed = name.trim();
    if (trimmed.isEmpty) {
      _showError('Name can’t be empty.');
      return;
    }
    if (_categories.contains(trimmed)) {
      _showError('“$trimmed” already exists.');
      return;
    }

    setState(() {
      _categories.add(trimmed);
      _progress[trimmed] = 0.0;
      _controller.clear();
    });

    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_prefsKeyList, _categories);
  }

  void _showError(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Category View"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1) List with completion bars and percentage
            Expanded(
              child: _categories.isEmpty
                  ? const Center(child: Text('No categories yet.'))
                  : ListView.builder(
                itemCount: _categories.length,
                itemBuilder: (context, index) {
                  final name = _categories[index];
                  final progress = _progress[name] ?? 0.0;
                  final percent = (progress * 100).toStringAsFixed(0);
                  return ListTile(
                    title: Text(name),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: 4,
                          child: LinearProgressIndicator(
                            value: progress,
                          ),
                        ),
                      ],
                    ),
                    trailing: Text('$percent%'),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            // 2) Input & Add button at bottom (not too low)
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      labelText: 'New category',
                    ),
                    onSubmitted: _addCategory,
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: () => _addCategory(_controller.text),
                  child: const Text('Add'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}