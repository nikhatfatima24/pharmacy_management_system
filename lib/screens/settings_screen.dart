import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        backgroundColor: Colors.teal,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const SizedBox(height: 10),
          const Text(
            "General",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Card(
            child: ListTile(
              leading: const Icon(Icons.person),
              title: const Text("Profile"),
              subtitle: const Text("Edit your profile information"),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                // TODO: Navigate to profile screen
              },
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.lock),
              title: const Text("Change Password"),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                // TODO: Add change password functionality
              },
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.language),
              title: const Text("Language"),
              subtitle: const Text("Select app language"),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                // TODO: Add language selection
              },
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            "Preferences",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Card(
            child: SwitchListTile(
              title: const Text("Dark Mode"),
              secondary: const Icon(Icons.dark_mode),
              value: false, // you can connect it to a provider later
              onChanged: (val) {
                // TODO: Add theme switching
              },
            ),
          ),
          Card(
            child: SwitchListTile(
              title: const Text("Notifications"),
              secondary: const Icon(Icons.notifications),
              value: true,
              onChanged: (val) {
                // TODO: Add notifications toggle
              },
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            "Support",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Card(
            child: ListTile(
              leading: const Icon(Icons.help),
              title: const Text("Help & FAQ"),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                // TODO: Navigate to Help page
              },
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.contact_mail),
              title: const Text("Contact Us"),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                // TODO: Add email/contact functionality
              },
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.info),
              title: const Text("About App"),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                // TODO: Navigate to About page
              },
            ),
          ),
          const SizedBox(height: 20),
          Center(
            child: ElevatedButton.icon(
              onPressed: () {
                // TODO: Logout functionality
              },
              icon: const Icon(Icons.logout),
              label: const Text("Logout"),
              style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red, padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12)),
            ),
          ),
        ],
      ),
    );
  }
}
