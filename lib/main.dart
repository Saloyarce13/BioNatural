import 'package:flutter/material.dart';

// Admin screens
import 'screens/AdminDashboard.dart';
import 'screens/AdminProfile.dart';
import 'screens/CheckoutOrder.dart';
import 'screens/LoginScreen.dart';
import 'screens/OrdersManagement.dart';
import 'screens/ProductCatalog.dart';
import 'screens/RolesManagement.dart';
import 'screens/SalesManagement.dart';
import 'screens/ShoppingCart.dart';
import 'screens/UsersManagement.dart';

// Client screens
import 'screens/client_profile.dart' as cp;
import 'screens/OrderHistory.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/LoginScreen',

      routes: {
        // ---------------- LOGIN ----------------
        '/LoginScreen': (_) => const LoginScreen(),
        '/login': (_) => const LoginScreen(),

        // ---------------- ADMIN ----------------
        '/AdminDashboard': (_) => const AdminDashboardPage(),
        '/admin': (_) => const AdminDashboardPage(),

        '/AdminProfile': (_) => const AdminProfilePage(),
        '/admin-profile': (_) => const AdminProfilePage(),

        '/RolesManagement': (_) => const RolesManagement(),
        '/roles': (_) => const RolesManagement(),

        '/UsersManagement': (_) => const UsersManagementScreen(),
        '/users': (_) => const UsersManagementScreen(),

        '/OrdersManagement': (context) =>
            OrdersManagementScreen(
              onNavigate: (screen) {
                Navigator.pushReplacementNamed(context, '/AdminDashboard');
              },
            ),
        '/orders': (context) =>
            OrdersManagementScreen(
              onNavigate: (screen) {
                Navigator.pushReplacementNamed(context, '/AdminDashboard');
              },
            ),
        '/orders-management': (context) =>
            OrdersManagementScreen(
              onNavigate: (screen) {
                Navigator.pushReplacementNamed(context, '/AdminDashboard');
              },
            ),

        '/SalesManagement': (_) => const SalesManagement(),
        '/sales': (_) => const SalesManagement(),

        // ---------------- CLIENT ----------------
        '/ProductCatalog': (_) => const ProductCatalogScreen(),
        '/product-catalog': (_) => const ProductCatalogScreen(),

        '/ShoppingCart': (_) => const ShoppingCartScreen(),
        '/cart': (_) => const ShoppingCartScreen(),

        '/ClientProfile': (context) => cp.ClientProfileScreen(
              onNavigate: (route) {
                if (route == cp.Screen.catalog) {
                  Navigator.pushReplacementNamed(context, '/ProductCatalog');
                } else if (route == cp.Screen.orderHistory) {
                  Navigator.pushReplacementNamed(context, '/OrderHistory');
                } else if (route == cp.Screen.clientProfile) {
                  Navigator.pushReplacementNamed(context, '/ClientProfile');
                } else if (route == cp.Screen.cart) {
                  Navigator.pushReplacementNamed(context, '/ShoppingCart');
                } else if (route == cp.Screen.login) {
                  Navigator.pushNamedAndRemoveUntil(
                      context, '/LoginScreen', (_) => false);
                }
              },
            ),

        '/OrderHistory': (context) => OrderHistoryScreen(
              onNavigate: (route) {
                if (route == cp.Screen.catalog) {
                  Navigator.pushReplacementNamed(context, '/ProductCatalog');
                } else if (route == cp.Screen.orderHistory) {
                  Navigator.pushReplacementNamed(context, '/OrderHistory');
                } else if (route == cp.Screen.clientProfile) {
                  Navigator.pushReplacementNamed(context, '/ClientProfile');
                } else if (route == cp.Screen.cart) {
                  Navigator.pushReplacementNamed(context, '/ShoppingCart');
                }
              },
            ),

        // ---------------- CHECKOUT ----------------
        '/CheckoutOrder': (context) => CheckoutOrder(
              cart: const [],
              onCompleteOrder: () =>
                  Navigator.pushReplacementNamed(context, '/OrderHistory'),
              onBack: () => Navigator.pop(context),
            ),
      },
    );
  }
}
