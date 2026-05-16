// lib/config/router/app_router.dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quikpair/presentation/pages/auth/login_screen.dart';
import 'package:quikpair/presentation/pages/dashboard/dashboard_screen.dart';
import 'package:quikpair/presentation/providers/auth_provider.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/login',
    redirect: (BuildContext context, GoRouterState state) async {
      // Get auth state from Riverpod
      final container = ProviderContainer();
      final isLoggedIn = container.read(isLoggedInProvider);

      // If not logged in and not on login screen, redirect to login
      if (!isLoggedIn && state.fullPath != '/login' && state.fullPath != '/register') {
        return '/login';
      }

      // If logged in and on login/register, redirect to dashboard
      if (isLoggedIn && (state.fullPath == '/login' || state.fullPath == '/register')) {
        return '/dashboard';
      }

      return null; // No redirect needed
    },
    routes: [
      // Auth routes
      GoRoute(
        path: '/login',
        name: 'login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/register',
        name: 'register',
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: '/forgot-password',
        name: 'forgot-password',
        builder: (context, state) => const ForgotPasswordScreen(),
      ),

      // Main app routes
      GoRoute(
        path: '/dashboard',
        name: 'dashboard',
        builder: (context, state) => const DashboardScreen(),
      ),

      // Customers routes
      GoRoute(
        path: '/customers',
        name: 'customers',
        builder: (context, state) => const CustomerListScreen(),
        routes: [
          GoRoute(
            path: ':id',
            name: 'customer-detail',
            builder: (context, state) {
              final id = state.pathParameters['id']!;
              return CustomerDetailScreen(customerId: id);
            },
          ),
          GoRoute(
            path: 'new',
            name: 'customer-create',
            builder: (context, state) => const CustomerFormScreen(),
          ),
        ],
      ),

      // Repairs routes
      GoRoute(
        path: '/repairs',
        name: 'repairs',
        builder: (context, state) => const RepairListScreen(),
        routes: [
          GoRoute(
            path: ':id',
            name: 'repair-detail',
            builder: (context, state) {
              final id = state.pathParameters['id']!;
              return RepairDetailScreen(repairId: id);
            },
          ),
          GoRoute(
            path: 'new',
            name: 'repair-create',
            builder: (context, state) => const RepairFormScreen(),
          ),
        ],
      ),

      // Invoices routes
      GoRoute(
        path: '/invoices',
        name: 'invoices',
        builder: (context, state) => const InvoiceListScreen(),
        routes: [
          GoRoute(
            path: ':id',
            name: 'invoice-detail',
            builder: (context, state) {
              final id = state.pathParameters['id']!;
              return InvoicePreviewScreen(invoiceId: id);
            },
          ),
          GoRoute(
            path: 'new',
            name: 'invoice-create',
            builder: (context, state) => const InvoiceCreateScreen(),
          ),
        ],
      ),

      // Inventory routes
      GoRoute(
        path: '/inventory',
        name: 'inventory',
        builder: (context, state) => const InventoryListScreen(),
        routes: [
          GoRoute(
            path: ':id',
            name: 'stock-detail',
            builder: (context, state) {
              final id = state.pathParameters['id']!;
              return StockDetailScreen(stockId: id);
            },
          ),
        ],
      ),

      // Reports routes
      GoRoute(
        path: '/reports',
        name: 'reports',
        builder: (context, state) => const ReportsScreen(),
        routes: [
          GoRoute(
            path: 'sales',
            name: 'sales-report',
            builder: (context, state) => const SalesReportScreen(),
          ),
          GoRoute(
            path: 'expenses',
            name: 'expense-report',
            builder: (context, state) => const ExpenseReportScreen(),
          ),
          GoRoute(
            path: 'analytics',
            name: 'analytics',
            builder: (context, state) => const AnalyticsScreen(),
          ),
        ],
      ),

      // Settings routes
      GoRoute(
        path: '/settings',
        name: 'settings',
        builder: (context, state) => const SettingsScreen(),
        routes: [
          GoRoute(
            path: 'profile',
            name: 'profile',
            builder: (context, state) => const ProfileScreen(),
          ),
        ],
      ),

      // 404 route
      GoRoute(
        path: '/404',
        builder: (context, state) => const Scaffold(
          body: Center(
            child: Text('Page not found'),
          ),
        ),
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      appBar: AppBar(title: const Text('Error')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Error: ${state.error}'),
            ElevatedButton(
              onPressed: () => context.go('/dashboard'),
              child: const Text('Go to Dashboard'),
            ),
          ],
        ),
      ),
    ),
  );
}

// Placeholder screens (to be implemented)
class RegisterScreen extends StatelessWidget {
  const RegisterScreen({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) => const Scaffold(body: Center(child: Text('Register')));
}

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) => const Scaffold(body: Center(child: Text('Forgot Password')));
}

class CustomerListScreen extends StatelessWidget {
  const CustomerListScreen({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) => const Scaffold(body: Center(child: Text('Customer List')));
}

class CustomerDetailScreen extends StatelessWidget {
  final String customerId;
  const CustomerDetailScreen({Key? key, required this.customerId}) : super(key: key);
  @override
  Widget build(BuildContext context) => Scaffold(body: Center(child: Text('Customer: $customerId')));
}

class CustomerFormScreen extends StatelessWidget {
  const CustomerFormScreen({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) => const Scaffold(body: Center(child: Text('Create Customer')));
}

class RepairListScreen extends StatelessWidget {
  const RepairListScreen({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) => const Scaffold(body: Center(child: Text('Repair List')));
}

class RepairDetailScreen extends StatelessWidget {
  final String repairId;
  const RepairDetailScreen({Key? key, required this.repairId}) : super(key: key);
  @override
  Widget build(BuildContext context) => Scaffold(body: Center(child: Text('Repair: $repairId')));
}

class RepairFormScreen extends StatelessWidget {
  const RepairFormScreen({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) => const Scaffold(body: Center(child: Text('Create Repair')));
}

class InvoiceListScreen extends StatelessWidget {
  const InvoiceListScreen({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) => const Scaffold(body: Center(child: Text('Invoice List')));
}

class InvoicePreviewScreen extends StatelessWidget {
  final String invoiceId;
  const InvoicePreviewScreen({Key? key, required this.invoiceId}) : super(key: key);
  @override
  Widget build(BuildContext context) => Scaffold(body: Center(child: Text('Invoice: $invoiceId')));
}

class InvoiceCreateScreen extends StatelessWidget {
  const InvoiceCreateScreen({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) => const Scaffold(body: Center(child: Text('Create Invoice')));
}

class InventoryListScreen extends StatelessWidget {
  const InventoryListScreen({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) => const Scaffold(body: Center(child: Text('Inventory List')));
}

class StockDetailScreen extends StatelessWidget {
  final String stockId;
  const StockDetailScreen({Key? key, required this.stockId}) : super(key: key);
  @override
  Widget build(BuildContext context) => Scaffold(body: Center(child: Text('Stock: $stockId')));
}

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) => const Scaffold(body: Center(child: Text('Reports')));
}

class SalesReportScreen extends StatelessWidget {
  const SalesReportScreen({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) => const Scaffold(body: Center(child: Text('Sales Report')));
}

class ExpenseReportScreen extends StatelessWidget {
  const ExpenseReportScreen({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) => const Scaffold(body: Center(child: Text('Expense Report')));
}

class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) => const Scaffold(body: Center(child: Text('Analytics')));
}

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) => const Scaffold(body: Center(child: Text('Settings')));
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) => const Scaffold(body: Center(child: Text('Profile')));
}
