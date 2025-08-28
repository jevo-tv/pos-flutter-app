import 'package:flutter/material.dart';

class AddEditProductPage extends StatelessWidget {
  const AddEditProductPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('إضافة / تعديل منتج'), // Add / Edit Product
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            TextField(
              decoration: InputDecoration(
                labelText: 'اسم المنتج', // Product Name
                border: OutlineInputBorder(),
                isDense: true,
              ),
            ),
            SizedBox(height: 16.0),
            TextField(
              decoration: InputDecoration(
                labelText: 'السعر', // Price
                border: OutlineInputBorder(),
                isDense: true,
              ),
              keyboardType: TextInputType.numberWithOptions(decimal: true),
              textAlign: TextAlign.right, // Align text to the right for numbers
            ),
            SizedBox(height: 16.0),
            TextField(
              decoration: InputDecoration(
                labelText: 'المخزون', // Stock
                border: OutlineInputBorder(),
                isDense: true,
              ),
              keyboardType: TextInputType.number,
              textAlign: TextAlign.right, // Align text to the right for numbers
            ),
            SizedBox(height: 16.0),
            TextField(
              decoration: InputDecoration(
                labelText: 'الباركود', // Barcode
                border: OutlineInputBorder(),
                isDense: true,
              ),
              textAlign: TextAlign.right, // Align text to the right for barcodes (usually numbers)
            ),
            SizedBox(height: 16.0),
            // Placeholder for variants or other details
            Container(
              padding: EdgeInsets.all(12.0),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(4.0),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'تفاصيل إضافية / خيارات', // Additional Details / Variants
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8.0),
                  Text('مكان لوضع حقول إضافية للvariants أو التفاصيل'), // Placeholder for variants or details
                ],
              ),
            ),
            SizedBox(height: 24.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () {
                    // TODO: Implement save product logic
                  },
                  child: Text('حفظ'), // Save
                ),
                OutlinedButton(
                  onPressed: () {
                    // TODO: Implement cancel logic
                    Navigator.pop(context); // Assuming this page is shown as a dialog or pushed onto a stack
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