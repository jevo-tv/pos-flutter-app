import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class InventoryPage extends StatelessWidget {
  const InventoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('صفحة المخزون'), // Inventory Page
        actions: [
          IconButton(
            icon: const Icon(Icons.cloud_upload),
            tooltip: 'استيراد CSV', // Import CSV
            onPressed: () {
              // TODO: Implement CSV import
            },
          ),
          IconButton(
            icon: const Icon(Icons.cloud_download),
            tooltip: 'تصدير CSV', // Export CSV
            onPressed: () {
              // TODO: Implement CSV export
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Placeholder for a search bar or filtering options
            Padding(
              padding: const EdgeInsets.only(bottom: 16.0),
              child: TextField(
                decoration: InputDecoration(
                  labelText: 'بحث عن منتج', // Search for product
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: 10, // Placeholder for number of products
                itemBuilder: (context, index) {
                  return Card(
                    margin: const EdgeInsets.only(bottom: 12.0),
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Placeholder for Product Image
                          Container(
                            width: 80,
                            height: 80,
                            color: Colors.grey[300],
                            child: const Icon(Icons.image, size: 40, color: Colors.grey),
                          ),
                          const SizedBox(width: 16.0),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'اسم المنتج ${index + 1}', // Product Name {index + 1}
                                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                                ),
                                const SizedBox(height: 4.0),
                                Text('السعر: XX.XX', style: TextStyle(fontSize: 16)), // Price: XX.XX
                                const SizedBox(height: 4.0),
                                Text('المخزون: XX', style: TextStyle(fontSize: 16)), // Stock: XX
                                const SizedBox(height: 8.0),
                                // Placeholder for Variants (Radio Buttons)
                                const Text('الخيارات:', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)), // Variants:
                                Row(
                                  children: [
                                    // TODO: Implement actual radio buttons for variants
                                    Text('خيار 1'), // Option 1
                                    Radio(value: 1, groupValue: 0, onChanged: (val) {}),
                                    Text('خيار 2'), // Option 2
                                    Radio(value: 2, groupValue: 0, onChanged: (val) {}),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              IconButton(icon: const Icon(Icons.point_of_sale), tooltip: 'بيع', onPressed: () {}), // Sell
                              IconButton(icon: const Icon(Icons.edit), tooltip: 'تعديل', onPressed: () {
                                context.go('/inventory/edit');
                              }), // Edit
                              IconButton(icon: const Icon(Icons.delete), tooltip: 'حذف', onPressed: () {}), // Delete
                            ],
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
    );
  }
}