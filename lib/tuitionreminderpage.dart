import 'package:flutter/material.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'notifications.dart';

class TuitionReminderPage extends StatefulWidget {
  const TuitionReminderPage({Key? key}) : super(key: key);

  @override
  State<TuitionReminderPage> createState() => _TuitionReminderPageState();
}

class _TuitionReminderPageState extends State<TuitionReminderPage> {
  final List<Map<String, dynamic>> reminders = [];

  Future<void> _scheduleTuitionNotification(DateTime date, String note) async {
    try {
      await flutterLocalNotificationsPlugin.zonedSchedule(
        date.millisecondsSinceEpoch,
        'Tuition Reminder',
        note,
        tz.TZDateTime.from(date.subtract(Duration(days: 3)), tz.local),
        const NotificationDetails(
          android: AndroidNotificationDetails(
            'tuition_channel_id',
            'Tuition Reminders',
            importance: Importance.max,
            priority: Priority.high,
          ),
        ),
        androidAllowWhileIdle: true,
        uiLocalNotificationDateInterpretation:
        UILocalNotificationDateInterpretation.absoluteTime,
        matchDateTimeComponents: DateTimeComponents.dateAndTime,
      );
    } catch (e) {
      print("Notification error: \$e");
    }
  }

  void _addReminder(BuildContext context) {
    DateTime? selectedDate;
    TextEditingController noteController = TextEditingController();

    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: Text('Add Tuition Reminder'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: noteController,
                decoration: InputDecoration(labelText: 'Reminder Note'),
              ),
              SizedBox(height: 10),
              ElevatedButton(
                onPressed: () async {
                  final pickedDate = await showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime(2023),
                    lastDate: DateTime(2030),
                  );
                  if (pickedDate != null) {
                    setState(() {
                      selectedDate = pickedDate;
                    });
                  }
                },
                child: Text(selectedDate == null
                    ? 'Pick Date'
                    : selectedDate.toString().split(" ")[0]),
              ),
            ],
          ),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text('Cancel')),
            ElevatedButton(
              onPressed: () {
                if (selectedDate != null && noteController.text.isNotEmpty) {
                  setState(() {
                    reminders.add({
                      'date': selectedDate,
                      'note': noteController.text,
                    });
                  });
                  _scheduleTuitionNotification(
                      selectedDate!, noteController.text);
                  Navigator.pop(context);
                }
              },
              child: Text('Add'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Tuition Reminders'),
        backgroundColor: Colors.deepPurple,
      ),
      body: reminders.isEmpty
          ? Center(child: Text('No reminders yet.'))
          : ListView.builder(
        itemCount: reminders.length,
        itemBuilder: (context, index) {
          final item = reminders[index];
          return ListTile(
            title: Text(item['note']),
            subtitle:
            Text("Due on: ${item['date'].toString().split(' ')[0]}"),
            trailing: IconButton(
              icon: Icon(Icons.delete),
              onPressed: () {
                setState(() {
                  reminders.removeAt(index);
                });
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.deepPurple,
        onPressed: () => _addReminder(context),
        child: Icon(Icons.add),
      ),
    );
  }
}
