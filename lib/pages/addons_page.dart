import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AddonsPage extends StatelessWidget {
  const AddonsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('إدارة الإضافات'), // Add-ons Management
      ),
      body: ListView.builder(        itemCount: 8, // Adjust itemCount to include General Settings
        itemBuilder: (context, index) {
 // E-commerce Builder ListTile
          if (index == 0) {
            return ListTile(
              title: const Text('منشئ المتجر الإلكتروني'), // E-commerce Storefront Builder
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                context.go('/ecommerce_builder');
              },
            );
          }
          // User Management ListTile
          if (index == 1) {
            return ListTile(
              title: const Text('إدارة المستخدمين'), // User Management
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                context.go('/users');
              },
            );
          }
          // General Settings ListTile
          if (index == 2) {
            return ListTile(
              title: const Text('الإعدادات العامة'), // General Settings
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                context.go('/settings');
              },
            );
          }          // Existing ListTiles for other add-ons
          return ListTile(
            title: Text('إضافة رقم ${index - 1}'), // Adjust index for the new items
            trailing: Switch(
              // Placeholder for toggle state, adjust index
              value: (index - 2) % 2 == 0,
              onChanged: (bool value) {
                // TODO: Implement add-on activation/deactivation
              },
            ),
          ); 
        },
      ),
    );
  }
}