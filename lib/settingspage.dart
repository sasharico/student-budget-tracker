import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  final Function(bool) onToggleCoopMode;
  final bool coopModeStatus;

  const SettingsPage({
    super.key,
    required this.onToggleCoopMode,
    required this.coopModeStatus,
  });

  @override
  _SettingsPageState createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  late bool isCoopModeEnabled;

  @override
  void initState() {
    super.initState();
    isCoopModeEnabled = widget.coopModeStatus;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Settings"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListTile(
              title: Text("Enable Co-Op Mode"),
              trailing: Switch(
                value: isCoopModeEnabled,
                onChanged: (bool value) {
                  setState(() {
                    isCoopModeEnabled = value;
                  });
                  widget.onToggleCoopMode(value);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
