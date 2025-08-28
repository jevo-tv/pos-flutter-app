import 'package:flutter/material.dart';

class CustomerDetailsPage extends StatelessWidget {
  const CustomerDetailsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('تفاصيل العميل'), // Customer Details
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Customer Profile (Placeholder)
              Card(
                elevation: 2.0,
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'ملف العميل', // Customer Profile
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 8.0),
                      // Placeholder for customer details (name, contact, address)
                      Text('الاسم: [اسم العميل]'), // Name: [Customer Name]
                      Text('الهاتف: [رقم الهاتف]'), // Phone: [Phone Number]
                      Text('العنوان: [عنوان العميل]'), // Address: [Customer Address]
                    ],
                  ),
                ),
              ),
              SizedBox(height: 16.0),

              // Previous Invoices (Placeholder)
              Card(
                elevation: 2.0,
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'الفواتير السابقة', // Previous Invoices
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 8.0),
                      // Placeholder for a list of previous invoices
                      Container(
                        height: 150, // Placeholder height
                        color: Colors.grey[200],
                        child: Center(
                          child: Text(
                            'قائمة الفواتير السابقة', // List of Previous Invoices
                            style: TextStyle(color: Colors.grey[600]),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 16.0),

              // Internal Notes (Placeholder)
              Card(
                elevation: 2.0,
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'ملاحظات داخلية', // Internal Notes
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 8.0),
                      // Placeholder for internal notes
                      TextField(
                        maxLines: 3,
                        decoration: InputDecoration(
                          hintText: 'أضف ملاحظات هنا...', // Add notes here...
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}