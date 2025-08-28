import 'package:flutter/material.dart';

class InvoiceDetailsPage extends StatelessWidget {
  const InvoiceDetailsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('تفاصيل الفاتورة'), // Invoice Details
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Placeholder for Invoice Header Info (Invoice Number, Date, Customer)
              Card(
                elevation: 2.0,
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'رقم الفاتورة: [رقم]', // Invoice Number: [Number]
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        textAlign: TextAlign.right,
                      ),
                      SizedBox(height: 8.0),
                      Text(
                        'التاريخ: [التاريخ]', // Date: [Date]
                        style: TextStyle(fontSize: 16),
                        textAlign: TextAlign.right,
                      ),
                      SizedBox(height: 8.0),
                      Text(
                        'العميل: [اسم العميل]', // Customer: [Customer Name]
                        style: TextStyle(fontSize: 16),
                        textAlign: TextAlign.right,
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 16.0),

              // Placeholder for Invoice Items List
              Text(
                'عناصر الفاتورة', // Invoice Items
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                textAlign: TextAlign.right,
              ),
              SizedBox(height: 8.0),
              Card(
                elevation: 2.0,
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Placeholder for individual invoice item
                      ListTile(
                        title: Text('اسم المنتج'), // Product Name
                        trailing: Text('الكمية x السعر = الإجمالي'), // Quantity x Price = Total
                        contentPadding: EdgeInsets.zero,
                      ),
                      Divider(),
                      ListTile(
                        title: Text('اسم منتج آخر'), // Another Product Name
                        trailing: Text('الكمية x السعر = الإجمالي'), // Quantity x Price = Total
                        contentPadding: EdgeInsets.zero,
                      ),
                      // Add more ListTiles for other items
                    ],
                  ),
                ),
              ),
              SizedBox(height: 16.0),

              // Placeholder for Invoice Summary (Subtotal, Discount, Tax, Total)
              Card(
                elevation: 2.0,
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'الإجمالي الفرعي: [المبلغ]', // Subtotal: [Amount]
                        style: TextStyle(fontSize: 16),
                        textAlign: TextAlign.right,
                      ),
                      SizedBox(height: 4.0),
                      Text(
                        'الخصم: [المبلغ]', // Discount: [Amount]
                        style: TextStyle(fontSize: 16),
                        textAlign: TextAlign.right,
                      ),
                      SizedBox(height: 4.0),
                      Text(
                        'الضريبة: [المبلغ]', // Tax: [Amount]
                        style: TextStyle(fontSize: 16),
                        textAlign: TextAlign.right,
                      ),
                      SizedBox(height: 8.0),
                      Text(
                        'الإجمالي الكلي: [المبلغ]', // Total: [Amount]
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        textAlign: TextAlign.right,
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 16.0),

              // Placeholder for Payment Information
              Text(
                'معلومات الدفع', // Payment Information
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                textAlign: TextAlign.right,
              ),
              SizedBox(height: 8.0),
              Card(
                elevation: 2.0,
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'المبلغ المدفوع: [المبلغ]', // Amount Paid: [Amount]
                        style: TextStyle(fontSize: 16),
                        textAlign: TextAlign.right,
                      ),
                      SizedBox(height: 4.0),
                      Text(
                        'المبلغ المتبقي: [المبلغ]', // Remaining Amount: [Amount]
                        style: TextStyle(fontSize: 16),
                        textAlign: TextAlign.right,
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 16.0),

              // Placeholder for Action Buttons (e.g., Print, Share, Export)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      // TODO: Implement Print
                    },
                    child: Text('طباعة'), // Print
                  ),
                  ElevatedButton(
                    onPressed: () {
                      // TODO: Implement Share
                    },
                    child: Text('مشاركة'), // Share
                  ),
                  ElevatedButton(
                    onPressed: () {
                      // TODO: Implement Export
                    },
                    child: Text('تصدير'), // Export
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}