import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('الصفحة الرئيسية'), // Home Page
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'أهلاً بك، [اسم المستخدم]!', // Welcome, [Username]!
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2, // Two columns in the grid
                crossAxisSpacing: 16.0,
                mainAxisSpacing: 16.0,
                children: [
                  _buildModuleButton(context, Icons.shopping_cart, 'المبيعات'), // Sales
                  _buildModuleButton(context, Icons.shopping_bag, 'المشتريات'), // Purchases
                  _buildModuleButton(context, Icons.account_balance_wallet, 'المالية'), // Finance
                  _buildModuleButton(context, Icons.inventory, 'المنتجات'), // Products
                  _buildModuleButton(context, Icons.bar_chart, 'التقارير'), // Reports
                  _buildModuleButton(context, Icons.people, 'العملاء'), // Customers
                ],
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildQuickActionButton(context, 'استلام'), // Receive
                _buildQuickActionButton(context, 'صرف'), // Disburse
              ],
            ),
            const SizedBox(height: 20),
            const Text(
              'هدف المبيعات:', // Sales Target: 
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            // Placeholder for Sales Target Progress Bar
            Card(
              elevation: 2.0,
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    LinearProgressIndicator(
                      value: 0.6, // Placeholder value (60%)
                      backgroundColor: Colors.grey[300],
                      color: Colors.blue,
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      '60% من الهدف', // 60% of target
                      style: TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
  Widget _buildModuleButton(BuildContext context, IconData icon, String label) {
    String route;
    // Determine the route based on the label
    if (label == 'المبيعات') route = '/sell';
    else if (label == 'المشتريات') route = '/buy';
    else if (label == 'المنتجات') route = '/inventory';
    else if (label == 'العملاء') route = '/customers';
    else if (label == 'المالية') route = '/cash';
    else if (label == 'التقارير') route = '/invoices'; // Using invoices route for reports for now
    else route = '/'; // Default to home if not recognized

    return Card(
      child: InkWell(
        onTap: () {
          context.go(route);
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: Colors.blue),
            const SizedBox(height: 8),
            Text(label, style: const TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
  Widget _buildQuickActionButton(BuildContext context, String label) {
    return ElevatedButton(
      onPressed: () {
        print('$label Quick Action Triggered');
      },
      child: Text(label),
    );
  }
}