import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/cart_provider.dart';    // Import cart logic

// Widget for displaying each coffee item
class ItemCard extends StatelessWidget {
  final String itemName;
  final String description;
  final double price;
  final String imagePath;

  // Constructor (required values must be provided)
  const ItemCard({
    super.key,
    required this.itemName,
    required this.description,
    required this.price,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      // Space inside the card
      padding: EdgeInsets.all(10),

      // Styling of the card
      decoration: BoxDecoration(
        color: Colors.grey[300],    // background color
        borderRadius: BorderRadius.circular(10),    // rounded corners
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,   // align left
        children: [
          // Image takes remaining space and fills width
          Expanded(
            child: 
            Image.asset(
              imagePath,    // image from assets folder
              fit: BoxFit.cover,    // fills the space
              width: double.infinity,   // full width
            )
          ),

          const SizedBox(height: 8),    // space between elements

          // Item Name on menu
          Text(
            itemName,
            style: TextStyle(fontWeight: FontWeight.bold),
          ),

          // Item Description on menu
          Text(
            description,
            style: const TextStyle(fontSize: 14, color: Colors.black54),
          ),

          // Item Price on menu
          Text(
            '₱${price.toStringAsFixed(2)}',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),

          // Add button aligned to bottom right
          Align(
            alignment: Alignment.bottomRight,
            child: IconButton(
              icon: const Icon(Icons.add_circle_outline),
              onPressed: () {
                // Add item to cart using Provider
                // context.read = access provider WITHOUT rebuilding UI
                context.read<CartProvider>().addItem(
                  itemName,
                  description,
                  price,
                  imagePath,
                );

                // Show confirmation message (SnackBar)
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('$itemName added to cart.'),
                    duration: const Duration(seconds: 1),   // disappears quickly
                  ),
                );
              },
            ),
          )
        ],
      ),
    );
  }
}