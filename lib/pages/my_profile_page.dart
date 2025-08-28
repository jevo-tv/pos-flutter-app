import 'package:flutter/material.dart';

class MyProfilePage extends StatelessWidget {
  const MyProfilePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ملفي الشخصي'), // My Profile
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            // Placeholder for Personal Information
            Text(
              'المعلومات الشخصية', // Personal Information
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              textAlign: TextAlign.right, // RTL alignment
            ),
            SizedBox(height: 8.0),
            TextField(
              decoration: InputDecoration(
                labelText: 'الاسم', // Name
                border: OutlineInputBorder(),
              ),
              textAlign: TextAlign.right, // RTL alignment
            ),
            SizedBox(height: 16.0),

            // Placeholder for Change Password
            Text(
              'تغيير كلمة المرور', // Change Password
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              textAlign: TextAlign.right, // RTL alignment
            ),
            SizedBox(height: 8.0),
            TextField(
              decoration: InputDecoration(
                labelText: 'كلمة المرور الحالية', // Current Password
                border: OutlineInputBorder(),
              ),
              obscureText: true,
              textAlign: TextAlign.right, // RTL alignment
            ),
            SizedBox(height: 8.0),
            TextField(
              decoration: InputDecoration(
                labelText: 'كلمة المرور الجديدة', // New Password
                border: OutlineInputBorder(),
              ),
              obscureText: true,
              textAlign: TextAlign.right, // RTL alignment
            ),
            SizedBox(height: 8.0),
            TextField(
              decoration: InputDecoration(
                labelText: 'تأكيد كلمة المرور الجديدة', // Confirm New Password
                border: OutlineInputBorder(),
              ),
              obscureText: true,
              textAlign: TextAlign.right, // RTL alignment
            ),
            SizedBox(height: 24.0),

            // Save Button
            ElevatedButton(
              onPressed: () {
                // TODO: Implement save functionality
              },
              child: Text('حفظ التغييرات'), // Save Changes
            ),
          ],
        ),
      ),
    );
  }
}