import 'package:flutter/material.dart';

class ProfileSettingsPage extends StatelessWidget {
  const ProfileSettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile & Settings"),
        backgroundColor: Colors.green,
      ),
      body: ListView(
        children: [
          const ListTile(
            leading: Icon(Icons.person, color: Colors.green),
            title: Text("Username"),
            subtitle: Text("John Doe"),
          ),
          const Divider(),
          const ListTile(
            leading: Icon(Icons.email, color: Colors.orange),
            title: Text("Email"),
            subtitle: Text("john@example.com"),
          ),
          const Divider(),
          SwitchListTile(
            title: const Text("Dark Mode"),
            value: false,
            onChanged: (val) {},
            secondary: const Icon(Icons.dark_mode, color: Colors.purple),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.info, color: Colors.blue),
            title: const Text("About App"),
            onTap: () {},
          ),
        ],
      ),
    );
  }
}
