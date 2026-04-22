import 'package:flutter/material.dart';
import 'basket_page.dart';    // Import the basket page (where selected items are shown)
import 'item_card.dart';    // Import custom widget for displaying each coffee item
import 'package:provider/provider.dart';
import 'providers/cart_provider.dart';  // Import cart logic (stores selected items)

// Home screen of the app
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  // Static list of coffee items (data source)
  static const List<Map<String, dynamic>> items = [
    {"name": "Espresso", "description": "Strong & bold shot", "price": 100.0, "image": "assets/img/espresso.jpg"},
    {"name": "Latte", "description": "Smooth & creamy", "price": 120.0, "image": "assets/img/latte.jpg"},
    {"name": "Cappuccino", "description": "Frothy & rich", "price": 130.0, "image": "assets/img/cappuccino.jpg"},
    {"name": "Mocha", "description": "Chocolatey & sweet", "price": 140.0, "image": "assets/img/mocha.jpeg"},
    {"name": "Americano", "description": "Light & refreshing", "price": 110.0, "image": "assets/img/americano.jpg"},
    {"name": "Macchiato", "description": "Espresso with milk", "price": 125.0, "image": "assets/img/macchiato.jpg"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Top bar of the app
      appBar: AppBar(
        title: const Text('COFFEELOVER'),
        centerTitle: true,
      ),

      // Main content of the screen
      body: GridView.builder(
        padding: EdgeInsets.all(16),  // space around grid
        itemCount: items.length,  // number of items

        // Defines grid layout (2 columns)
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,      // 2 items per row
          crossAxisSpacing: 10,   // horizontal spacing
          mainAxisSpacing: 10,    // vertical spacing
          childAspectRatio: 0.85  //keeps cards from being too tall/short (controls card shape)
        ),

        // Builds each item in the grid
        itemBuilder: (context, index) {
          return ItemCard(
            itemName: items[index]['name']!,            // coffee name
            description: items[index]['description']!,  // description
            price: items[index]['price']!,              // price
            imagePath: items[index]['image']!,          // image path
          );
        },
      ),

      // Floating button with cart icon + badge
      floatingActionButton: Consumer<CartProvider>(

      // Rebuilds when cart changes
      builder: (context, cart, child) {
        return Stack(
          alignment: Alignment.topRight,    // position badge
          children: [

            // Floating Action Button (cart button)
            FloatingActionButton(
              onPressed: () {
                // Navigate to Basket Page when clicked
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const BasketPage(),
                  ),
                );
              },
              child: const Icon(Icons.shopping_basket),
            ),

            // Show red badge ONLY if there are items in cart
            if (cart.totalItemCount > 0)
              Positioned(
                right: 0,
                top: 0,
                child: Container(
                  padding: const EdgeInsets.all(6),   // spacing inside badge
                  decoration: BoxDecoration(
                    color: Colors.red,    // badge color
                    shape: BoxShape.circle,   // makes it round
                  ),
                  child: Text(
                    '${cart.totalItemCount}',   // number of items in cart
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    ),

    // Position of floating button (bottom right)
    floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
}
}