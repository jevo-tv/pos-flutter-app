import 'package:flutter/material.dart';

class EcommerceBuilderPage extends StatelessWidget {
  const EcommerceBuilderPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isLargeScreen = screenWidth > 800; // Adjust breakpoint as needed

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'منشئ المتجر الإلكتروني',
        ), // E-commerce Storefront Builder
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: isLargeScreen
            ? Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Customization Panel (Placeholder)
                  Expanded(
                    flex: 1,
                    child: Container(
                      color: Colors.grey[200],
                      child: const Center(
                        child: Text('لوحة التخصيص'),
                      ), // Customization Panel
                    ),
                  ),
                  const SizedBox(width: 16.0),
                  // Live Preview Area (Placeholder)
                  Expanded(
                    flex: 2,
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey),
                      ),
                      child: const Center(
                        child: Text('معاينة حية للمتجر'),
                      ), // Live Storefront Preview
                    ),
                  ),
                ],
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Customization Panel (Placeholder)
                  Container(
                    height: 200, // Placeholder height
                    color: Colors.grey[200],
                    child: const Center(
                      child: Text('لوحة التخصيص'),
                    ), // Customization Panel
                  ),
                  const SizedBox(height: 16.0),
                  // Live Preview Area (Placeholder)
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey),
                      ),
                      child: const Center(
                        child: Text('معاينة حية للمتجر'),
                      ), // Live Storefront Preview
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
