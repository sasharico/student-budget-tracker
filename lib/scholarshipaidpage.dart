// scholarshipaidpage.dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class ScholarshipAidPage extends StatefulWidget {
  const ScholarshipAidPage({super.key});

  @override
  State<ScholarshipAidPage> createState() => _ScholarshipAidPageState();
}

class _ScholarshipAidPageState extends State<ScholarshipAidPage> {
  final List<Map<String, dynamic>> aidEntries = [];

  void _addAidEntry(BuildContext context) {
    TextEditingController sourceController = TextEditingController();
    TextEditingController amountController = TextEditingController();
    DateTime selectedDate = DateTime.now();

    showDialog(
      context: context,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setDialogState) {
            return AlertDialog(
              title: Text('Add Aid / Scholarship'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: sourceController,
                    decoration: InputDecoration(labelText: 'Source (e.g. FAFSA, Drexel Grant)'),
                  ),
                  TextField(
                    controller: amountController,
                    decoration: InputDecoration(labelText: 'Amount'),
                    keyboardType: TextInputType.number,
                  ),
                  TextButton(
                    onPressed: () async {
                      final picked = await showDatePicker(
                        context: context,
                        initialDate: selectedDate,
                        firstDate: DateTime(2023),
                        lastDate: DateTime(2030),
                      );
                      if (picked != null) {
                        setDialogState(() {
                          selectedDate = picked;
                        });
                      }
                    },
                    child: Text('Disbursement Date: ${DateFormat.yMMMd().format(selectedDate)}'),
                  ),
                ],
              ),
              actions: [
                TextButton(onPressed: () => Navigator.pop(ctx), child: Text('Cancel')),
                TextButton(
                  onPressed: () {
                    final source = sourceController.text;
                    final amount = double.tryParse(amountController.text);
                    if (source.isNotEmpty && amount != null) {
                      setState(() {
                        aidEntries.add({
                          'source': source,
                          'amount': amount,
                          'date': selectedDate,
                        });
                      });
                      Navigator.pop(ctx);
                    }
                  },
                  child: Text('Save'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Scholarship & Aid Tracker'),
        backgroundColor: Colors.teal,
      ),
      body: aidEntries.isEmpty
          ? Center(child: Text('No aid entries yet.'))
          : ListView.builder(
        itemCount: aidEntries.length,
        itemBuilder: (context, index) {
          final entry = aidEntries[index];
          return ListTile(
            title: Text(entry['source']),
            subtitle: Text(
              'Amount: \$${entry['amount'].toStringAsFixed(2)}\nDate: ${DateFormat.yMMMd().format(entry['date'])}',
            ),
            trailing: IconButton(
              icon: Icon(Icons.delete),
              onPressed: () {
                setState(() {
                  aidEntries.removeAt(index);
                });
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _addAidEntry(context),
        backgroundColor: Colors.teal,
        child: Icon(Icons.add),
      ),
    );
  }
}
