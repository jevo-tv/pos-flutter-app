import 'package:flutter/material.dart';

class AddEditUserPage extends StatelessWidget {
  const AddEditUserPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('إضافة / تعديل مستخدم'), // Add / Edit User
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              decoration: InputDecoration(
                labelText: 'الاسم', // Name
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16.0),
            TextField(
              decoration: InputDecoration(
                labelText: 'الدور', // Role
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16.0),
            TextField(
              decoration: InputDecoration(
                labelText: 'الصلاحيات', // Permissions
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 24.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () {
                    // TODO: Implement save user logic
                  },
                  child: Text('حفظ'), // Save
                ),
                ElevatedButton(
                  onPressed: () {
                    // TODO: Implement cancel logic
                  },
                  child: Text('إلغاء'), // Cancel
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}