import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class Item {
  String type;
  String name;
  String location;

  Item({required this.type, required this.name, required this.location});
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const LostFoundPage(),
    );
  }
}

class LostFoundPage extends StatefulWidget {
  const LostFoundPage({super.key});

  @override
  State<LostFoundPage> createState() => _LostFoundPageState();
}

class _LostFoundPageState extends State<LostFoundPage> {
  final List<Item> items = [];

  final nameController = TextEditingController();
  final locationController = TextEditingController();

  final formKey = GlobalKey<FormState>();

  String type = 'Lost';

  @override
  void dispose() {
    nameController.dispose();
    locationController.dispose();
    super.dispose();
  }

  void showForm({int? index}) {
    if (index != null) {
      nameController.text = items[index].name;
      locationController.text = items[index].location;
      type = items[index].type;
    } else {
      nameController.clear();
      locationController.clear();
      type = 'Lost';
    }

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(index == null ? 'Add Item' : 'Edit Item'),

          content: Form(
            key: formKey,

            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DropdownButtonFormField<String>(
                  initialValue: type,

                  decoration: const InputDecoration(
                    labelText: 'Type',
                    border: OutlineInputBorder(),
                  ),

                  items: const [
                    DropdownMenuItem(value: 'Lost', child: Text('Lost')),

                    DropdownMenuItem(value: 'Found', child: Text('Found')),
                  ],

                  onChanged: (value) {
                    type = value!;
                  },

                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please select a type';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 12),

                TextFormField(
                  controller: nameController,

                  decoration: const InputDecoration(
                    labelText: 'Item Description',
                    hintText: 'e.g., Black Wallet',
                    border: OutlineInputBorder(),
                  ),

                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter an item description';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 12),

                TextFormField(
                  controller: locationController,

                  decoration: const InputDecoration(
                    labelText: 'Location',
                    hintText: 'e.g., Library',
                    border: OutlineInputBorder(),
                  ),

                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter a location';
                    }

                    return null;
                  },
                ),
              ],
            ),
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Cancel'),
            ),

            FilledButton(
              onPressed: () {
                if (!formKey.currentState!.validate()) {
                  return;
                }

                setState(() {
                  if (index == null) {
                    items.add(
                      Item(
                        type: type,
                        name: nameController.text.trim(),
                        location: locationController.text.trim(),
                      ),
                    );
                  } else {
                    items[index] = Item(
                      type: type,
                      name: nameController.text.trim(),
                      location: locationController.text.trim(),
                    );
                  }
                });

                Navigator.pop(context);
              },

              child: Text(index == null ? 'Add' : 'Save'),
            ),
          ],
        );
      },
    );
  }

  void deleteItem(int index) {
    showDialog(
      context: context,

      builder: (context) {
        return AlertDialog(
          title: const Text('Delete Item?'),

          content: const Text('Are you sure you want to delete this item?'),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Cancel'),
            ),

            FilledButton(
              onPressed: () {
                setState(() {
                  items.removeAt(index);
                });

                Navigator.pop(context);
              },

              child: const Text('Delete'),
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
        title: const Text(
          'Lost & Found',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),

      body: items.isEmpty
          ? const Center(
              child: Text(
                'No lost or found items.',
                style: TextStyle(fontSize: 18),
              ),
            )
          : ListView.builder(
              itemCount: items.length,

              itemBuilder: (context, index) {
                final item = items[index];

                return Card(
                  child: ListTile(
                    leading: Icon(
                      item.type == 'Lost' ? Icons.search : Icons.check,
                      color: item.type == 'Lost' ? Colors.red : Colors.green,
                    ),

                    title: Text(
                      '${item.type}: ${item.name}',
                      style: TextStyle(
                        color: item.type == 'Lost' ? Colors.red : Colors.green,
                      ),
                    ),

                    subtitle: Text(
                      'Location: ${item.location}',
                      style: const TextStyle(fontStyle: FontStyle.italic),
                    ),

                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,

                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.blue),

                          onPressed: () {
                            showForm(index: index);
                          },
                        ),

                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),

                          onPressed: () {
                            deleteItem(index);
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),

      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          showForm();
        },
        icon: const Icon(Icons.add),
        label: const Text('Add Item'),
        elevation: 4,
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }
}
