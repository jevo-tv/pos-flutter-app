import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CustomersPage extends StatelessWidget {
  const CustomersPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Basic layout for Customers Page
    return Scaffold(
      appBar: AppBar(
        title: const Text('صفحة العملاء'), // Customers Page
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Sorting Options (Placeholder)
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text('ترتيب حسب:'), // Sort by:
                SizedBox(width: 8),
                DropdownButton<String>(
                  value: 'total_spend', // Placeholder value
                  items: [
                    DropdownMenuItem(value: 'total_spend', child: Text('إجمالي الإنفاق')), // Total Spend
                    DropdownMenuItem(value: 'balance', child: Text('الرصيد')), // Balance
                  ],
                  onChanged: (value) {
                    // TODO: Implement sorting
                  },
                ),
              ],
            ),
            SizedBox(height: 16.0),

            // Customer List (Placeholder)
            Expanded(
              flex: 2,
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                ),
                child: ListView.builder(
                  itemCount: 10, // Placeholder for number of customers
                  itemBuilder: (context, index) {
                    return ListTile(
                      leading: CircleAvatar(child: Text('${index + 1}')),
                      title: Text('العميل ${index + 1}'), // Customer {index + 1}
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('إجمالي الإنفاق: XXXX'), // Total Spend: XXXX
                          Text('الرصيد: YYYY'), // Balance: YYYY
                        ],
                      ),
                      onTap: () {
                        context.go('/customers/details/${index + 1}');
                      },
                    );
                  },
                ),
              ),
            ),
            SizedBox(height: 16.0),

            // Customer Profile Details (Placeholder)
            Expanded(
              flex: 3,
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                ),
                padding: const EdgeInsets.all(16.0),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'تفاصيل العميل', // Customer Details
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 8.0),
                      TextField(
                        decoration: InputDecoration(
                          labelText: 'الاسم', // Name
                          border: OutlineInputBorder(),
                          isDense: true,
                        ),
                      ),
                      SizedBox(height: 8.0),
                      TextField(
                        decoration: InputDecoration(
                          labelText: 'رقم الهاتف', // Phone Number
                          border: OutlineInputBorder(),
                          isDense: true,
                        ),
                      ),
                      SizedBox(height: 8.0),
                      TextField(
                        decoration: InputDecoration(
                          labelText: 'العنوان', // Address
                          border: OutlineInputBorder(),
                          isDense: true,
                        ),
                      ),
                      SizedBox(height: 16.0),
                      Text(
                        'الفواتير', // Invoices
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 8.0),
                      // Placeholder for invoices list
                      Container(height: 100, color: Colors.grey[300]),
                      SizedBox(height: 16.0),
                      Text(
                        'حالة الائتمان', // Credit Status
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 8.0),
                      // Placeholder for credit status
                      Container(height: 50, color: Colors.grey[300]),
                      SizedBox(height: 16.0),
                      Text(
                        'ملاحظات داخلية', // Internal Notes
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 8.0),
                      TextField(
                        maxLines: 3,
                        decoration: InputDecoration(
                          labelText: 'أدخل ملاحظات', // Enter notes
                          border: OutlineInputBorder(),
                          isDense: true,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(height: 16.0),

            // Action Buttons (Placeholders)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(onPressed: () {}, child: Text('تصدير CSV')), // Export CSV
                ElevatedButton(onPressed: () {}, child: Text('حفظ لقطة')), // Save Snapshot
                ElevatedButton(onPressed: () {}, child: Text('مشاركة')), // Share
              ],
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () { context.go('/customers/edit'); },
        child: const Icon(Icons.add),
      ),
    );
  }
}