import 'package:flutter/material.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('الإعدادات العامة'), // General Settings
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          ExpansionTile(
            title: const Text('إعدادات الحساب/الشركة'), // Account/Company Settings
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    TextField(
                      decoration: InputDecoration(labelText: 'اسم الشركة'), // Company Name
                    ),
                    SizedBox(height: 16.0),
                    TextField(
                      decoration: InputDecoration(labelText: 'شعار الشركة (URL أو تحميل)'), // Company Logo (URL or Upload)
                    ),
                    SizedBox(height: 16.0),
                    TextField(
                      decoration: InputDecoration(labelText: 'عنوان الشركة'), // Company Address
                    ),
                    SizedBox(height: 16.0),
                    ElevatedButton(onPressed: null, child: Text('حفظ')), // Save
                  ],
                ),
              ),
            ],
          ),
          ExpansionTile(
            title: const Text('إعدادات الضرائب والخصومات'), // Tax & Discounts Settings
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text('قائمة الضرائب (placeholder)'), // Tax List (placeholder)
                    SizedBox(height: 16.0),
                    Text('قواعد الخصم (placeholder)'), // Discount Rules (placeholder)
                    SizedBox(height: 16.0),
                    ElevatedButton(onPressed: null, child: Text('حفظ')), // Save
                  ],
                ),
              ),
            ],
          ),
          ExpansionTile(
            title: const Text('إعدادات العملة'), // Currency Settings
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    TextField(
                      decoration: InputDecoration(labelText: 'العملة الأساسية'), // Primary Currency
                    ),
                    SizedBox(height: 16.0),
                    Text('إعدادات العملات الأخرى (placeholder)'), // Other Currency Settings (placeholder)
                    SizedBox(height: 16.0),
                    ElevatedButton(onPressed: null, child: Text('حفظ')), // Save
                  ],
                ),
              ),
            ],
          ),
          ExpansionTile(
            title: const Text('إعدادات المخازن'), // Warehouses Management
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text('قائمة المخازن (placeholder)'), // Warehouse List (placeholder)
                    SizedBox(height: 16.0),
                    ElevatedButton(onPressed: null, child: Text('إضافة مخزن')), // Add Warehouse
                  ],
                ),
              ),
            ],
          ),
          ExpansionTile(
            title: const Text('إعدادات الخزائن'), // Cash Registers Management
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text('قائمة الخزائن (placeholder)'), // Cash Register List (placeholder)
                    SizedBox(height: 16.0),
                    ElevatedButton(onPressed: null, child: Text('إضافة خزينة')), // Add Cash Register
                  ],
                ),
              ),
            ],
          ),
          ExpansionTile(
            title: const Text('إعدادات قوالب الفواتير والطابعة'), // Invoice & Printer Config
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text('إعدادات قوالب الفواتير (placeholder)'), // Invoice Template Settings (placeholder)
                    SizedBox(height: 16.0),
                    Text('إعدادات الطابعة الحرارية (placeholder)'), // Thermal Printer Settings (placeholder)
                    SizedBox(height: 16.0),
                    ElevatedButton(onPressed: null, child: Text('حفظ')), // Save
                  ],
                ),
              ),
            ],
          ),
          ExpansionTile(
            title: const Text('إعدادات النسخ الاحتياطي'), // Backup Settings
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text('جدولة النسخ الاحتياطي (placeholder)'), // Backup Schedule (placeholder)
                    SizedBox(height: 16.0),
                    ElevatedButton(onPressed: null, child: Text('تشغيل نسخة احتياطية الآن')), // Run Backup Now
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}