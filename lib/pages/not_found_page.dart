import 'package:flutter/material.dart';

class NotFoundPage extends StatelessWidget {
  const NotFoundPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('صفحة غير موجودة'), // Not Found Page
      ),
      body: const Center(
        child: Text(
          '404 - صفحة غير موجودة', // 404 - Not Found Page
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}