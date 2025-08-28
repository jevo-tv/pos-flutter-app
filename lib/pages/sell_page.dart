import 'package:flutter/material.dart';

class SellPage extends StatelessWidget {
  const SellPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // This is a basic layout. A real Sell page would likely be more complex
    // and use different widgets and state management.
    return Scaffold(
      appBar: AppBar(
        title: const Text('صفحة البيع'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          textDirection: TextDirection.rtl, // Ensure RTL alignment for the column
          children: [
            // Product Search and Barcode Scan (Placeholders)
            Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      labelText: 'بحث المنتج أو مسح الباركود', // Search Product or Scan Barcode
                      border: OutlineInputBorder(),
                    ),
                  ),
                ), // Expanded takes care of RTL order within the row
                SizedBox(width: 8.0),
                ElevatedButton(
                  onPressed: () {
                    // TODO: Implement barcode scan
                  },
                  child: Icon(Icons.barcode_reader),
                ),
              ],
            ),

            SizedBox(height: 16.0),

            // Product List (Placeholder)
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                ),
                child: Center(
                  child: Text(
                    'قائمة المنتجات', // Product List
                    style: TextStyle(fontSize: 18, color: Colors.grey),
                  ),
                ),
              ),
            ),
            SizedBox(height: 16.0),

            // Quick Customer Input (Placeholders)
            Align(
            Text(
              'معلومات العميل', // Customer Information
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8.0),
            TextField(
              decoration: InputDecoration(
                labelText: 'الاسم', // Name
                border: OutlineInputBorder(),
                isDense: true,
                floatingLabelBehavior: FloatingLabelBehavior.always, // Keeps label visible for RTL
              ),
            ),
            SizedBox(height: 8.0),
            TextField(
              decoration: InputDecoration(
                labelText: 'رقم الهاتف', // Phone Number
                border: OutlineInputBorder(),
                isDense: true,
                floatingLabelBehavior: FloatingLabelBehavior.always,
              ),
            ),
            SizedBox(height: 8.0),
            TextField(
              decoration: InputDecoration(
                labelText: 'العنوان', // Address
                border: OutlineInputBorder(),
                isDense: true,
                floatingLabelBehavior: FloatingLabelBehavior.always,
              ),
            ),
            ), // End of Align for Customer Information section
            SizedBox(height: 16.0),

            // Cart Controls (Placeholders) - Column is already RTL
            Text(
              'المنتجات المضافة', // Added Products
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8.0),
            // Placeholder for cart items with controls (quantity, price, discount)
            Container(
              height: 100, // Placeholder height
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
              ),
              child: Center(
                child: Text('عناصر سلة التسوق', style: TextStyle(color: Colors.grey)), // Shopping Cart Items
              ),
            ),
            SizedBox(height: 16.0),
            TextField(
              decoration: InputDecoration(
                labelText: 'المبلغ المدفوع', // Paid Amount
                border: OutlineInputBorder(),
                isDense: true,
                floatingLabelBehavior: FloatingLabelBehavior.always,
              ),
            ),
            SizedBox(height: 16.0),

            // Action Buttons (Placeholders)
            _buildActionButton('حفظ الفاتورة'), // Save Invoice
            _buildActionButton('تصدير كـ JPG'), // Export as JPG
            _buildActionButton('مشاركة (واتساب/بريد إلكتروني)'), // Share (WhatsApp/Email)
            _buildActionButton('فتح آخر فاتورة'), // Open Last Invoice
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: ElevatedButton(
        onPressed: () {
          // TODO: Implement action
        },
        child: Text(text),
      ),
    );
  }
}