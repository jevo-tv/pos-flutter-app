import 'package:flutter/material.dart';

class BuyPage extends StatelessWidget {
 const BuyPage({Key? key}) : super(key: key);

 @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
 title: const Text('صفحة الشراء'), // Buy Page
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: LayoutBuilder(
          builder: (context, constraints) {
            if (constraints.maxWidth > 600) {
              // Larger screens: side-by-side layout
              return Row(
          children: [
            // Product List and Search (Left Side)
            Expanded(
              flex: 2,
              child: Column(
                children: [
                  TextField(
                    decoration: InputDecoration(
                      labelText: 'بحث عن منتج أو مسح باركود', // Search for product or scan barcode
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 16),
                  Expanded(
                    child: ListView.builder(
                      itemCount: 10, // Placeholder for product list
                      itemBuilder: (context, index) {
                        return ListTile(
                          title: Text('منتج ${index + 1}'), // Product {index + 1}
                          subtitle: Text('السعر: XX.XX'), // Price: XX.XX
                          trailing: IconButton(
                            icon: Icon(Icons.add),
                            onPressed: () {
                              // TODO: Add product to cart
                            },
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(width: 16),
            // Cart and Actions (Right Side)
            Expanded(
              flex: 3,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'معلومات المورد', // Supplier Information
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  TextField(
                    decoration: InputDecoration(
                      labelText: 'اسم المورد', // Supplier Name
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 8),
                  TextField(
                    decoration: InputDecoration(
                      labelText: 'هاتف المورد', // Supplier Phone
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 16),
                  Text(
                    'تفاصيل المنتج', // Product Details
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  TextField(
                    decoration: InputDecoration(
                      labelText: 'سعر الشراء', // Purchase Price
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.numberWithOptions(decimal: true),
                  ),
                  SizedBox(height: 8),
                  TextField(
                    decoration: InputDecoration(
                      labelText: 'سعر البيع المقترح', // Suggested Sell Price
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.numberWithOptions(decimal: true),
                  ),
                  SizedBox(height: 16),
                  Text(
                    'سلة الشراء', // Purchase Cart
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  // Placeholder for Cart Items
                  Expanded(
                    child: ListView.builder(
                      itemCount: 3, // Placeholder for cart items
                      itemBuilder: (context, index) {
                        return ListTile(
                          title: Text('منتج في السلة ${index + 1}'), // Product in Cart {index + 1}
                          trailing: Text('الكمية: X'), // Quantity: X
                        );
                      },
                    ),
                  ),
                  SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      ElevatedButton(onPressed: () {}, child: Text('حفظ فاتورة')), // Save Invoice
                      ElevatedButton(onPressed: () {}, child: Text('تصدير JPG')), // Export JPG
                      ElevatedButton(onPressed: () {}, child: Text('مشاركة')), // Share
                      ElevatedButton(onPressed: () {}, child: Text('فتح آخر فاتورة')), // Open Last Invoice
                    ],
                  ),
                  SizedBox(height: 8),
                  ElevatedButton(onPressed: () {}, child: Text('توليد باركود')), // Generate Barcode
                ],
              ),
            ),
          ],
        );
              );
            } else {
              // Smaller screens: stacked layout
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Product List and Search
                  TextField(
                    decoration: InputDecoration(
                      labelText: 'بحث عن منتج أو مسح باركود', // Search for product or scan barcode
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 16),
                  Expanded(
                    flex: 2, // Give more space to product list on small screens
                    child: ListView.builder(
                      itemCount: 10, // Placeholder for product list
                      itemBuilder: (context, index) {
                        return ListTile(
                          title: Text('منتج ${index + 1}', textAlign: TextAlign.right), // Product {index + 1}
                          subtitle: Text('السعر: XX.XX', textAlign: TextAlign.right), // Price: XX.XX
                          trailing: IconButton(
                            icon: Icon(Icons.add),
                            onPressed: () {
                              // TODO: Add product to cart
                            },
                          ),
                        );
                      },
                    ),
                  ),
                  SizedBox(height: 16),
                  // Supplier Information
                  Text(
                    'معلومات المورد', // Supplier Information
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.right,
                  ),
                  SizedBox(height: 8),
                  TextField(
                    decoration: InputDecoration(
                      labelText: 'اسم المورد', // Supplier Name
                      border: OutlineInputBorder(),
                    ),
                    textAlign: TextAlign.right,
                  ),
                  SizedBox(height: 8),
                  TextField(
                    decoration: InputDecoration(
                      labelText: 'هاتف المورد', // Supplier Phone
                      border: OutlineInputBorder(),
                    ),
                    textAlign: TextAlign.right,
                  ),
                  SizedBox(height: 16),
                  // Product Details and Cart (Stacked Below Supplier Info)
                  Expanded( // Give more space to the combined details and cart section
                    flex: 3,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _buildProductDetailsAndCart(context),
                      ],
                    ),
                  ),
                ],
              );
            }
          }

  Widget _buildProductDetailsAndCart(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'تفاصيل المنتج', // Product Details
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          textAlign: TextAlign.right,
        ),
        SizedBox(height: 8),
        TextField(
          decoration: InputDecoration(
            labelText: 'سعر الشراء', // Purchase Price
            border: OutlineInputBorder(),
          ),
          keyboardType: TextInputType.numberWithOptions(decimal: true),
          textAlign: TextAlign.right,
        ),
        SizedBox(height: 8),
        TextField(
          decoration: InputDecoration(
            labelText: 'سعر البيع المقترح', // Suggested Sell Price
            border: OutlineInputBorder(),
          ),
          keyboardType: TextInputType.numberWithOptions(decimal: true),
          textAlign: TextAlign.right,
        ),
        SizedBox(height: 16),
        Text(
          'سلة الشراء', // Purchase Cart
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          textAlign: TextAlign.right,
        ),
        SizedBox(height: 8),
        // Placeholder for Cart Items
        Expanded(
          child: ListView.builder(
            itemCount: 3, // Placeholder for cart items
            itemBuilder: (context, index) {
              return ListTile(
                title: Text('منتج في السلة ${index + 1}', textAlign: TextAlign.right), // Product in Cart {index + 1}
                trailing: Text('الكمية: X'), // Quantity: X
              );
            },
          ),
        ),
      ],
    );
  }