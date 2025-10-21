import 'package:flutter/material.dart';
import 'add_medicine_screen.dart';

class MedicineListScreen extends StatefulWidget {
  const MedicineListScreen({super.key});

  @override
  State<MedicineListScreen> createState() => _MedicineListScreenState();
}

class _MedicineListScreenState extends State<MedicineListScreen> {
  final TextEditingController _searchController = TextEditingController();

  List<Map<String, String>> medicines = [
    {'name': 'Paracetamol', 'category': 'Tablet', 'price': '₹10'},
    {'name': 'Amoxicillin', 'category': 'Capsule', 'price': '₹25'},
    {'name': 'Cough Syrup', 'category': 'Liquid', 'price': '₹80'},
  ];

  List<Map<String, String>> filteredMedicines = [];

  @override
  void initState() {
    super.initState();
    filteredMedicines = List.from(medicines);
  }

  void _filterMedicines(String query) {
    setState(() {
      filteredMedicines = medicines
          .where((med) =>
              med['name']!.toLowerCase().contains(query.toLowerCase()) ||
              med['category']!.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  void _deleteMedicine(int index) {
    setState(() {
      medicines.removeAt(index);
      filteredMedicines = List.from(medicines);
    });
  }

  void _sortMedicines() {
    setState(() {
      medicines.sort((a, b) => a['name']!.compareTo(b['name']!));
      filteredMedicines = List.from(medicines);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Medicine List'),
        actions: [
          IconButton(
            icon: const Icon(Icons.sort_by_alpha),
            onPressed: _sortMedicines,
            tooltip: 'Sort by Name',
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(
              context, MaterialPageRoute(builder: (_) => const AddMedicineScreen()));
        },
        backgroundColor: Colors.teal,
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              controller: _searchController,
              onChanged: _filterMedicines,
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search),
                hintText: 'Search medicines...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: filteredMedicines.length,
              itemBuilder: (context, index) {
                final med = filteredMedicines[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  child: ListTile(
                    leading: const Icon(Icons.medication, color: Colors.teal),
                    title: Text(med['name']!),
                    subtitle: Text(med['category']!),
                    trailing: Wrap(
                      spacing: 8,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.blue),
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Edit Function (UI Only)'),
                              ),
                            );
                          },
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _deleteMedicine(index),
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
