import 'package:flutter/material.dart';
import 'billing_screen.dart';
import 'medicine_list_screen.dart';
import 'customer_screen.dart';
import 'reports_screen.dart';
import 'settings_screen.dart';

// new
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Icon(Icons.local_pharmacy, color: Colors.teal, size: 100),
          SizedBox(height: 20),
          Text(
            "Welcome to SmartPharma 💊",
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 10),
          Text(
            "Your all-in-one Pharmacy Management solution.",
            style: TextStyle(fontSize: 16),
          ),
        ],
      ),
    );
  }
}

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int selectedIndex = 0;

  final List<String> menuItems = [
    "Home",
    "Billing",
    "Medicines",
    "Customers",
    "Reports",
    "Settings",
  ];

  final List<Widget> screens = [
     HomeScreen(),
     BillingScreen(),
     MedicineListScreen(),
     CustomerScreen(),
     ReportsScreen(),
     SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          // Sidebar
          Container(
            width: 230,
            decoration: const BoxDecoration(
              color: Colors.teal,
              boxShadow: [
                BoxShadow(color: Colors.black26, offset: Offset(2, 0), blurRadius: 5),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const DrawerHeader(
                  child: Center(
                    child: Text(
                      "💊 SmartPharma",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                ...List.generate(menuItems.length, (index) {
                  return ListTile(
                    leading: Icon(
                      _getIcon(menuItems[index]),
                      color: selectedIndex == index ? Colors.white : Colors.white70,
                    ),
                    title: Text(
                      menuItems[index],
                      style: TextStyle(
                        color: selectedIndex == index ? Colors.white : Colors.white70,
                        fontWeight: selectedIndex == index
                            ? FontWeight.bold
                            : FontWeight.normal,
                      ),
                    ),
                    tileColor: selectedIndex == index
                        ? Colors.teal.shade700
                        : Colors.transparent,
                    onTap: () {
                      setState(() {
                        selectedIndex = index;
                      });
                    },
                  );
                }),
                const Spacer(),
                const Divider(color: Colors.white54),
                ListTile(
                  leading: const Icon(Icons.logout, color: Colors.white),
                  title: const Text("Logout", style: TextStyle(color: Colors.white)),
                  onTap: () {
                    Navigator.pushReplacementNamed(context, '/login');
                  },
                ),
              ],
            ),
          ),

          // Content Area
          Expanded(
            child: Container(
              color: Colors.grey.shade100,
              child: screens[selectedIndex],
            ),
          ),
        ],
      ),
    );
  }

  IconData _getIcon(String label) {
    switch (label) {
      case "Home":
        return Icons.home;
      case "Billing":
        return Icons.receipt_long;
      case "Medicines":
        return Icons.medical_services;
      case "Customers":
        return Icons.people;
      case "Reports":
        return Icons.bar_chart;
      case "Settings":
        return Icons.settings;
      default:
        return Icons.circle;
    }
  }
}
