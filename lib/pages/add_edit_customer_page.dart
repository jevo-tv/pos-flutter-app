import 'package:flutter/material.dart';

class AddEditCustomerPage extends StatelessWidget {
  const AddEditCustomerPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('إضافة / تعديل عميل'), // Add / Edit Customer
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              decoration: InputDecoration(
                labelText: 'اسم العميل', // Customer Name
                border: OutlineInputBorder(),
              ),
              textAlign: TextAlign.right,
            ),
            SizedBox(height: 16.0),
            TextField(
              decoration: InputDecoration(
                labelText: 'رقم الهاتف', // Phone Number
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.phone,
              textAlign: TextAlign.right,
            ),
            SizedBox(height: 16.0),
            TextField(
              decoration: InputDecoration(
                labelText: 'العنوان', // Address
                border: OutlineInputBorder(),
              ),
              textAlign: TextAlign.right,
            ),
            SizedBox(height: 16.0),
            TextField(
              decoration: InputDecoration(
                labelText: 'ملاحظات داخلية', // Internal Notes
                border: OutlineInputBorder(),
              ),
              maxLines: 3,
              textAlign: TextAlign.right,
            ),
            SizedBox(height: 24.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () {
                    // TODO: Implement save customer logic
                  },
                  child: Text('حفظ'), // Save
                ),
                OutlinedButton(
                  onPressed: () {
                    // TODO: Implement cancel logic
                    Navigator.of(context).pop(); // Example: Close modal/page
                  },
                  child: Text('إلغاء'), // Cancel
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}