import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
// Import CartProvider and CartItem
import '../providers/cart_provider.dart';

// PUBLIC class
class BasketItem extends StatelessWidget {
  final CartItem item;

  const BasketItem({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final cart = context.read<CartProvider>();

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.all(10),

        child: Row(
          children: [

            // Item image
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                item.imagePath,
                width: 80,
                height: 80,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(width: 10),

            // Item details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  // Name
                  Text(
                    item.name,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),

                  // Description
                  Text(item.description),

                  // Quantity controls
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.remove_circle_outline),
                        onPressed: () => cart.decrement(item.name),
                      ),

                      Text('${item.quantity}'),

                      IconButton(
                        icon: const Icon(Icons.add_circle_outline),
                        onPressed: () => cart.increment(item.name),
                      ),
                    ],
                  ),

                  // Total price of this item
                  Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      '₱${(item.price * item.quantity).toStringAsFixed(2)}',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}