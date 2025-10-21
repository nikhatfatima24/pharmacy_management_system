import 'package:flutter/material.dart';
import 'billing_screen.dart';
import 'medicine_list_screen.dart';
import 'customer_screen.dart';
import 'reports_screen.dart';
import 'settings_screen.dart';
import 'overview_screen.dart';

class SidebarDashboard extends StatefulWidget {
  @override
  State<SidebarDashboard> createState() => _SidebarDashboardState();
}

class _SidebarDashboardState extends State<SidebarDashboard> {
  int selectedIndex = 0;

  final List<String> menuItems = [
    'Overview',
    'Billing',
    'Medicines',
    'Customers',
    'Reports',
    'Settings',
  ];

  final List<IconData> menuIcons = [
    Icons.dashboard,
    Icons.point_of_sale,
    Icons.medical_services,
    Icons.people,
    Icons.bar_chart,
    Icons.settings,
  ];

  final List<Widget> pages = [
    OverviewScreen(),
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
            color: Colors.grey[100],
            child: Column(
              children: [
                const SizedBox(height: 40),
                const Text(
                  "💊 Pharmacy UI",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 40),
                Expanded(
                  child: ListView.builder(
                    itemCount: menuItems.length,
                    itemBuilder: (context, index) {
                      bool isSelected = selectedIndex == index;
                      return InkWell(
                        onTap: () {
                          setState(() => selectedIndex = index);
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              vertical: 14, horizontal: 20),
                          color: isSelected
                              ? Colors.teal.withOpacity(0.15)
                              : Colors.transparent,
                          child: Row(
                            children: [
                              Icon(
                                menuIcons[index],
                                color:
                                    isSelected ? Colors.teal : Colors.black54,
                              ),
                              const SizedBox(width: 12),
                              Text(
                                menuItems[index],
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: isSelected
                                      ? FontWeight.bold
                                      : FontWeight.normal,
                                  color: isSelected
                                      ? Colors.teal
                                      : Colors.black87,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),

          // Main content
          Expanded(
            child: Container(
              color: Colors.white,
              padding: const EdgeInsets.all(20),
              child: pages[selectedIndex],
            ),
          ),
        ],
      ),
    );
  }
}
