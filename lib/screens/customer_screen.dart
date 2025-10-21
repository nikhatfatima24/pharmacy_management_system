import 'package:flutter/material.dart';

class CustomerScreen extends StatefulWidget {
  const CustomerScreen({super.key});

  @override
  State<CustomerScreen> createState() => _CustomerScreenState();
}

class _CustomerScreenState extends State<CustomerScreen> {
  final TextEditingController _searchController = TextEditingController();

  List<Map<String, String>> customers = [
    {'name': 'Amit Sharma', 'phone': '9876543210', 'address': 'Delhi'},
    {'name': 'Priya Patel', 'phone': '9123456789', 'address': 'Mumbai'},
    {'name': 'John Doe', 'phone': '9001234567', 'address': 'Hyderabad'},
  ];

  List<Map<String, String>> filteredCustomers = [];

  @override
  void initState() {
    super.initState();
    filteredCustomers = List.from(customers);
  }

  void _filterCustomers(String query) {
    setState(() {
      filteredCustomers = customers
          .where((cust) =>
              cust['name']!.toLowerCase().contains(query.toLowerCase()) ||
              cust['phone']!.contains(query))
          .toList();
    });
  }

  void _addCustomerDialog({Map<String, String>? existingCustomer, int? index}) {
    final nameController =
        TextEditingController(text: existingCustomer?['name'] ?? '');
    final phoneController =
        TextEditingController(text: existingCustomer?['phone'] ?? '');
    final addressController =
        TextEditingController(text: existingCustomer?['address'] ?? '');

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        title: Text(existingCustomer == null ? 'Add Customer' : 'Edit Customer'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(labelText: 'Customer Name'),
              ),
              TextField(
                controller: phoneController,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(labelText: 'Phone Number'),
              ),
              TextField(
                controller: addressController,
                decoration: const InputDecoration(labelText: 'Address'),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final name = nameController.text.trim();
              final phone = phoneController.text.trim();
              final address = addressController.text.trim();

              if (name.isEmpty || phone.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Please fill all required fields')),
                );
                return;
              }

              setState(() {
                if (existingCustomer == null) {
                  customers.add({
                    'name': name,
                    'phone': phone,
                    'address': address,
                  });
                } else {
                  customers[index!] = {
                    'name': name,
                    'phone': phone,
                    'address': address,
                  };
                }
                filteredCustomers = List.from(customers);
              });

              Navigator.pop(context);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _deleteCustomer(int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Customer'),
        content: const Text('Are you sure you want to delete this customer?'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              setState(() {
                customers.removeAt(index);
                filteredCustomers = List.from(customers);
              });
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Customer Management'),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _addCustomerDialog(),
        backgroundColor: Colors.teal,
        child: const Icon(Icons.person_add),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              controller: _searchController,
              onChanged: _filterCustomers,
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search),
                hintText: 'Search by name or phone...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: filteredCustomers.length,
              itemBuilder: (context, index) {
                final cust = filteredCustomers[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  child: ListTile(
                    leading: const Icon(Icons.person, color: Colors.teal),
                    title: Text(cust['name']!),
                    subtitle:
                        Text('📞 ${cust['phone']}\n🏠 ${cust['address']}'),
                    isThreeLine: true,
                    trailing: Wrap(
                      spacing: 8,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.blue),
                          onPressed: () =>
                              _addCustomerDialog(existingCustomer: cust, index: index),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _deleteCustomer(index),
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
    );
  }
}
