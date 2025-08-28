# POS Web App Blueprint

## 1. Project Overview

This project aims to build a minimal, Arabic-only Point of Sale (POS) web application using Flutter Web. The core functionality will be kept lean, with advanced features implemented as optional add-ons activated per tenant. The app follows a SaaS model with secure login, offline-first architecture, responsive design, and role-based access control.

## 2. Implemented Features

The basic project structure has been set up, including directories for pages, widgets, models, and services.
Navigation using `go_router` is configured in `/lib/main.dart` with routes for the core pages: Home, Sell, Buy, Inventory, Customers, Cash, and Invoices. Arabic localization delegates are included in `/lib/main.dart` to support RTL display.

Navigation using `go_router` has been implemented for the module buttons on the Home Page (`/lib/pages/home_page.dart`).

The main theme has been updated to blue and gray with light/dark mode support in `/lib/main.dart`.

The basic UI for the Sell Page (`/lib/pages/sell_page.dart`) has been created with initial RTL adjustments.

The basic UI for the Buy Page (`/lib/pages/buy_page.dart`) has been created with responsive and RTL adjustments.

The basic UI for the Customers Page (`/lib/pages/customers_page.dart`) has been created with RTL adjustments and placeholders for the customer list, profile details, and action buttons.

 A basic UI for the User Management page (`/lib/pages/user_management_page.dart`) has been created with RTL adjustments and placeholders for the user list and add button.
 A basic UI for the Add/Edit User page (`/lib/pages/add_edit_user_page.dart`) has been created with RTL adjustments and placeholders for user details and action buttons.
 Routes for both User Management and Add/Edit User pages have been added in `/lib/main.dart/`.
 An entry for User Management has been added in the Add-ons page (`/lib/pages/addons_page.dart`).
The basic UI for the Cash Page (`/lib/pages/cash_page.dart`) has been created with RTL adjustments and placeholders for balance, receivables, transaction log, and action buttons.
 
The basic UI for the Invoices Page (`/lib/pages/invoices_page.dart`) has been created with RTL adjustments and placeholders for filtering, invoice list, and action buttons.

 A basic UI for the E-commerce Storefront Builder page (`/lib/pages/ecommerce_builder_page.dart`) has been created with responsive and RTL adjustments and placeholders for the customization panel and live preview. A route for this page has been added in `/lib/main.dart/` and an entry for it has been added in the Add-ons page (`/lib/pages/addons_page.dart`).

 The basic UI for the Invoice Details View page (`/lib/pages/invoice_details_page.dart`) has been created with RTL adjustments and placeholders for details. A route for this page has been added in `/lib/main.dart` with a path parameter. Navigation to this page is implemented from Invoices Page (`/lib/pages/invoices_page.dart`).

 The basic UI for the Customer Details Page (`/lib/pages/customer_details_page.dart`) has been created with RTL adjustments and placeholders for profile, invoices, and notes. A route for this page has been added in `/lib/main.dart` with a path parameter.

 The basic UI for the Add/Edit Customer Page (`/lib/pages/add_edit_customer_page.dart`) has been created with RTL adjustments and placeholders for details and action buttons. A route for this page has been added in `/lib/main.dart`.
 Navigation to Customer Details (`/lib/pages/customer_details_page.dart`) and Add/Edit Customer (`/lib/pages/add_edit_customer_page.dart`) pages is implemented from Customers Page (`/lib/pages/customers_page.dart`).

 The basic UI for the Add/Edit Product Page (`/lib/pages/add_edit_product_page.dart`) has been created with RTL adjustments and placeholders for details and action buttons. A route for this page has been added in `/lib/main.dart`. Navigation to this page is implemented from Inventory Page (`/lib/pages/inventory_page.dart`).

 A basic UI for the Add/Edit User page (`/lib/pages/add_edit_user_page.dart`) has been created with RTL adjustments and placeholders for user details and action buttons.


 A basic UI for the Add-ons Management System page (`/lib/pages/addons_page.dart`) has been created with RTL adjustments and placeholders for the add-on list and activation toggles. A route for this page has been added in `/lib/main.dart/`.

 A basic UI for the General Settings page (`/lib/pages/settings_page.dart`) has been created with RTL adjustments and sections for Account/Company, Tax & Discounts, Currency, Warehouses, Cash Registers, Invoice & Printer, and Backup settings. A route for this page has been added in `/lib/main.dart/` and an entry for it has been added in the Add-ons page (`/lib/pages/addons_page.dart`).

 The basic UI for the Audit Log page (`/lib/pages/audit_log_page.dart`) has been created with RTL adjustments and a placeholder for the log entries.
 The basic UI for the My Profile page (`/lib/pages/my_profile_page.dart`) has been created with RTL adjustments and placeholders for profile information and password change.
 The basic UI for the 404 Not Found page (`/lib/pages/not_found_page.dart`) has been created with an RTL adjusted simple message.
 The basic UI for the Error page (`/lib/pages/error_page.dart`) has been created with an RTL adjusted simple message.
 Routes for Audit Log, My Profile, 404 Not Found, and Error pages have been added in `/lib/main.dart/`, and `go_router` is configured to use the error pages.