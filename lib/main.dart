import 'package:flutter/material.dart';   // Import Flutter UI tools (buttons, layouts, etc.)
import 'package:provider/provider.dart';
import 'menu.dart';
import 'providers/cart_provider.dart';

// This is the starting point of the app
void main() {
  runApp(
    // Provides CartProvider to the entire app
    ChangeNotifierProvider(
      create: (_) => CartProvider(),  // Create an instance of CartProvider
      child: const CoffeeApp(), // The main app widget
    ),
  );
}

// Main app widget (does not change, so Stateless)
class CoffeeApp extends StatelessWidget {
  const CoffeeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Coffee Lover',  // Title of the app (used by the system)
      theme: ThemeData(
        primarySwatch: Colors.brown,  // App theme (sets colors and styles)
      ),
      home: const HomePage(), // First screen that appears when app runs
    );
  }
}

