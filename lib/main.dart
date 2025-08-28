import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'package:go_router/go_router.dart';
import 'package:flutter_pos_web_app/pages/home_page.dart';
import 'package:flutter_pos_web_app/pages/sell_page.dart';
import 'package:flutter_pos_web_app/pages/buy_page.dart';
import 'package:flutter_pos_web_app/pages/inventory_page.dart';
import 'package:flutter_pos_web_app/pages/customers_page.dart';
import 'package:flutter_pos_web_app/pages/cash_page.dart';
import 'package:flutter_pos_web_app/pages/invoices_page.dart';
import 'package:flutter_pos_web_app/pages/ecommerce_builder_page.dart';
import 'package:flutter_pos_web_app/pages/reports_page.dart';
import 'package:flutter_pos_web_app/pages/addons_page.dart';
import 'package:flutter_pos_web_app/pages/user_management_page.dart';
import 'package:flutter_pos_web_app/pages/settings_page.dart';
import 'package:flutter_pos_web_app/pages/add_edit_user_page.dart';
import 'package:flutter_pos_web_app/pages/audit_log_page.dart';
import 'package:flutter_pos_web_app/pages/my_profile_page.dart';
import 'package:flutter_pos_web_app/pages/not_found_page.dart';
import 'package:flutter_pos_web_app/pages/invoice_details_page.dart';
import 'package:flutter_pos_web_app/pages/customer_details_page.dart';
import 'package:flutter_pos_web_app/pages/add_edit_customer_page.dart';

import 'package:flutter_pos_web_app/pages/add_edit_product_page.dart';
import 'package:flutter_pos_web_app/pages/error_page.dart';
void main() {
 runApp(
    const ProviderScope(
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  final GoRouter _router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const HomePage(),
      ),
      GoRoute(path: '/sell', builder: (context, state) => const SellPage()),
      GoRoute(path: '/buy', builder: (context, state) => const BuyPage()),
      GoRoute(path: '/inventory', builder: (context, state) => const InventoryPage()),
      GoRoute(path: '/customers', builder: (context, state) => const CustomersPage()),
      GoRoute(path: '/cash', builder: (context, state) => const CashPage()),
      GoRoute(path: '/invoices', builder: (context, state) => const InvoicesPage()),
      GoRoute(path: '/reports', builder: (context, state) => const ReportsPage()),
      GoRoute(path: '/ecommerce_builder', builder: (context, state) => const EcommerceBuilderPage()),
      GoRoute(path: '/users', builder: (context, state) => const UserManagementPage()),
      GoRoute(path: '/settings', builder: (context, state) => const SettingsPage()),
      GoRoute(path: '/users/edit', builder: (context, state) => const AddEditUserPage()), 
      GoRoute(path: '/audit_log', builder: (context, state) => const AuditLogPage()),
      GoRoute(path: '/profile', builder: (context, state) => const MyProfilePage()),
      GoRoute(path: '/invoices/details/:id', builder: (context, state) => InvoiceDetailsPage(invoiceId: state.pathParameters['id'])),
      GoRoute(path: '/customers/details/:id', builder: (context, state) => CustomerDetailsPage(customerId: state.pathParameters['id'])),
      GoRoute(path: '/customers/edit', builder: (context, state) => const AddEditCustomerPage()),
      GoRoute(path: '/inventory/edit', builder: (context, state) => const AddEditProductPage()),
 GoRoute(path: '/addons', builder: (context, state) => const AddonsPage()),
    ],
    errorBuilder: (context, state) => const ErrorPage(),
    errorPageBuilder: (context, state) {
      return MaterialPage(child: const NotFoundPage());
    },
  );
  @override

  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'POS Web App',
      localizationsDelegates: [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: [const Locale('ar')],
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      )
      ,routerConfig: _router,
    );
  }
}
