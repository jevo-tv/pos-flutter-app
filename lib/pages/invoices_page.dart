import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class InvoicesPage extends StatelessWidget {
  const InvoicesPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
 return Scaffold(
      appBar: AppBar(
        title: const Text('صفحة الفواتير'), // Invoices Page
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Filters (Placeholders)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      labelText: 'الفترة', // Period
                      border: OutlineInputBorder(),
                      isDense: true,
                    ),
                  ),
                ),
                SizedBox(width: 8.0),
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      labelText: 'النوع', // Type
                      border: OutlineInputBorder(),
                      isDense: true,
                    ),
                  ),
                ),
                SizedBox(width: 8.0),
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      labelText: 'العميل', // Customer
                      border: OutlineInputBorder(),
                      isDense: true,
                    ),
                  ),
                ),
                SizedBox(width: 8.0),
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      labelText: 'القيمة', // Value
                      border: OutlineInputBorder(),
                      isDense: true,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16.0),

            // Invoice List (Placeholder)
            Expanded(
              child: ListView.builder(
                itemCount: 10, // Placeholder for invoices
                itemBuilder: (context, index) {
                  return Card(
                    elevation: 2.0,
                    margin: const EdgeInsets.only(bottom: 8.0),
                    child: ListTile(
                      title: Text('فاتورة رقم ${index + 1}'), // Invoice Number {index + 1}
                      subtitle: Text('العميل: [اسم العميل] - التاريخ: [التاريخ]'), // Customer: [Customer Name] - Date: [Date]
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: Icon(Icons.image), // JPG
                            onPressed: () {
                              // TODO: Export as JPG
                            },
                          ),
                          IconButton(
                            icon: Icon(Icons.share), // Share
                            onPressed: () {
                              // TODO: Share invoice
                            },
                          ),
                          IconButton(
                            icon: Icon(Icons.print), // Print
                            onPressed: () {
                              // TODO: Print invoice
                            },
                          ),
                        ],
                      ),
                      onTap: () {
                        context.go('/invoices/details/${index + 1}');
                      },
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