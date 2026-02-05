import 'package:flutter/material.dart';

import 'screens/login_screen.dart';
import 'screens/register_screen.dart';
import 'screens/product_list_screen.dart';
//import 'screens/product_details_screen.dart';
import 'screens/cart_screen.dart';
//import 'screens/orders_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      // 🔴 HALKAN: App-ku LOGIN ayuu ka bilaabmaa
      initialRoute: '/login',

      routes: {
        '/login': (context) => const LoginScreen(),
        '/register': (context) => const RegisterScreen(),
        '/products': (context) => const ProductListScreen(),
        //'/product-details': (context) => const ProductDetailsScreen(),
        '/cart': (context) => const CartScreen(),
        //'/orders': (context) => const OrdersScreen(),
      },
    );
  }
}