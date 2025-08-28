import 'package:flutter/material.dart';

class CashPage extends StatelessWidget {
  const CashPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Directionality( // Ensure RTL for the entire page
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('صفحة النقدية'), // Cash Page
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Real-time Balance (Placeholder)
              Card(
                elevation: 2.0,
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'الرصيد الحالي:', // Current Balance:
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        '12345.67 رس', // Placeholder Balance
                        style: TextStyle(fontSize: 24, color: Colors.blue),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Clickable Receivables (Placeholder)
              TextButton(
                onPressed: () {
                  // TODO: Implement clickable receivables action
                },
                child: const Text('عرض المستحقات'), // View Receivables
              ),
              const SizedBox(height: 16),

              // Transaction Log (Placeholder)
              const Text(
                'سجل المعاملات', // Transaction Log
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Expanded(
                child: ListView.builder(
                  itemCount: 10, // Placeholder for transactions
                  itemBuilder: (context, index) {
                    return ListTile(
                      leading: const Icon(Icons.attach_money),
                      title: Text('معاملة ${index + 1}'), // Transaction {index + 1}
                      subtitle: Text('التاريخ: YYYY-MM-DD، المبلغ: XX.XX'), // Date: YYYY-MM-DD, Amount: XX.XX
                      trailing: const Text('تفاصيل'), // Details
                      onTap: () {
                        // TODO: Implement view transaction details
                      },
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),

              // Receive and Disburse Buttons (Placeholders)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        // TODO: Implement Receive action
                      },
                      child: const Text('استلام نقدية'), // Receive Cash
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        // TODO: Implement Disburse action
                      },
                      child: const Text('صرف نقدية'), // Disburse Cash
                    ),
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