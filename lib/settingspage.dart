import 'package:flutter/material.dart';
import 'loginpage.dart';
import 'accountinfopage.dart';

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
  bool isDarkMode = false;
  bool isNotificationsEnabled = true;
  bool isLoggedIn = false; // Temporary login state (replace with real auth later)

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
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          // Co-Op Mode Toggle
          SwitchListTile(
            title: Text("Enable Co-Op Mode"),
            value: isCoopModeEnabled,
            onChanged: (bool value) {
              setState(() {
                isCoopModeEnabled = value;
              });
              widget.onToggleCoopMode(value);
            },
          ),

          // Notification Toggle
          SwitchListTile(
            title: Text("Enable Notifications"),
            value: isNotificationsEnabled,
            onChanged: (bool value) {
              setState(() {
                isNotificationsEnabled = value;
              });
            },
          ),

          Divider(),

          // Account Logic
          ListTile(
            leading: Icon(Icons.person),
            title: Text("Account"),
            subtitle: Text(isLoggedIn ? "View your profile" : "Sign in to view account"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => isLoggedIn ? AccountInfoPage() : LoginPage(),
                ),
              );
            },
          ),

          // About Section
          ListTile(
            leading: Icon(Icons.info),
            title: Text("About"),
            subtitle: Text("App version 1.0.0"),
            onTap: () {
              showAboutDialog(
                context: context,
                applicationName: "Student Budget Tracker",
                applicationVersion: "1.0.0",
                applicationIcon: Icon(Icons.monetization_on),
                children: [
                  Text("Built with Flutter.\nFor Drexel Hackathon."),
                ],
              );
            },
          ),

          SizedBox(height: 20),

          // Log Out Button
          Center(
            child: ElevatedButton.icon(
              onPressed: () {
                setState(() {
                  isLoggedIn = false;
                });
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Logged out")),
                );
              },
              icon: Icon(Icons.logout),
              label: Text("Log Out"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
              ),
            ),
          ),
        ],
      ),
    );
  }
}