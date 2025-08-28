import 'package:flutter/material.dart';

class ReportsPage extends StatelessWidget {
  const ReportsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('صفحة التقارير'), // Reports Page
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: LayoutBuilder(
          builder: (context, constraints) {
            if (constraints.maxWidth < 600) {
              // Mobile layout (stacked vertically)
              return Column(
                children: [
                  // Placeholder for list of reports
                  Container(
                    height: 200, // Placeholder height
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                    ),
                    child: const Center(
                      child: Text('قائمة التقارير الأساسية'), // Basic Reports List
                    ),
                  ),
                  const SizedBox(height: 16.0),
                  // Placeholder for report content
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey),
                      ),
                      child: const Center(
                        child: Text('محتوى التقرير'), // Report Content
                      ),
                    ),
                  ),
                ],
              );
            } else {
              // Desktop layout (side-by-side)
              return Row(
                children: [
                  // Placeholder for list of reports
                  Container(
                    width: 200, // Placeholder width
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                    ),
                    child: const Center(
                      child: Text('قائمة التقارير الأساسية'), // Basic Reports List
                    ),
                  ),
                  const SizedBox(width: 16.0),
                  // Placeholder for report content
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey),
                      ),
                      child: const Center(
                        child: Text('محتوى التقرير'), // Report Content
                      ),
                    ),
                  ),
                ],
              );
            }
          },
        ),
      ),
    );
  }
}