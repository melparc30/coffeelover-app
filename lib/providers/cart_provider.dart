import 'package:flutter/material.dart';

// Represents a single item in the basket
class CartItem {
  final String name;
  final String description;
  final double price;
  final String imagePath;
  int quantity;

// Constructor (creates a CartItem object)
  CartItem({
    required this.name,
    required this.description,
    required this.price,
    required this.imagePath,
    this.quantity = 1,    // default quantity is 1
  });
}

// This class manages the cart state
// ChangeNotifier allows it to notify the UI when something changes
class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];   // Private list of cart items

  List<CartItem> get items => _items;   // Public getter to access items (read-only outside)

  // Total number of items (including quantities)
  int get totalItemCount => _items.fold(0, (sum, item) => sum + item.quantity);

  // Total price of all items
  double get totalPrice => _items.fold(
        0,
        (sum, item) => sum + (item.price * item.quantity),
      );

  // Add item to cart
  void addItem(String name, String description, double price, String imagePath) {
    // Check if item already exists in cart
    final existing = _items.where((e) => e.name == name).toList();
    if (existing.isNotEmpty) {
      // If found → increase quantity
      existing.first.quantity++;
    } else {
      // If not found → add new item
      _items.add(
        CartItem(
          name: name, 
          description: description, 
          price: price, 
          imagePath: imagePath));
    }
    notifyListeners();    // Notify UI to update
  }

  // Increase quantity of a specific item
  void increment(String name) {
    // Find the item by name
    final item = _items.firstWhere((e) => e.name == name);
    // Increase quantity
    item.quantity++;
    // Update UI
    notifyListeners();
  }

  // Decrease quantity of a specific item
  void decrement(String name) {
    // Find the item
    final item = _items.firstWhere((e) => e.name == name);
    if (item.quantity > 1) {
      // If more than 1 → just decrease
      item.quantity--;
    } else {
      // If only 1 → remove item from cart
      _items.remove(item);
    }
    // Update UI
    notifyListeners();
  }
}