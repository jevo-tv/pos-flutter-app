import 'package:flutter/material.dart';

class ErrorPage extends StatelessWidget {
  const ErrorPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('حدث خطأ'), // Error Occurred
      ),
      body: const Center(
        child: Text(
          'حدث خطأ ما', // Something went wrong
          style: TextStyle(fontSize: 24, color: Colors.red),
        ),
      ),
    );
  }
}