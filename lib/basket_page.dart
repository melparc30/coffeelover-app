import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/cart_provider.dart';    // Import cart logic
import 'widgets/basket_item.dart';    // Import reusable widget for each basket item

// Basket screen where users see their selected items and checkout
class BasketPage extends StatelessWidget {
  const BasketPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Watch CartProvider → rebuild UI when cart changes
    final cart = context.watch<CartProvider>();

    return Scaffold(
      // Top bar within the basket page
      appBar: AppBar(
        title: const Text('YOUR BASKET'),
        centerTitle: false,
      ),

      // If cart is empty → show message
      body: cart.items.isEmpty
          ? const Center(
              child: Text(
                'Your basket is empty',
                style: TextStyle(fontSize: 18, color: Colors.black54),
              ),
            )
      
      // If NOT empty → show basket content
      : SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Loop through cart items and display each one using BasketItem widget
            ...cart.items.map((item) => BasketItem(item: item)),
            const SizedBox(height: 16),

            // Shipping Address
            const Text(
              'Shipping Address',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 8),

            // Input field for address
            TextField(
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.grey[200],
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(6)),
                contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10) ,
                hintText: 'Enter your address',
              ),
            ),

            const SizedBox(height: 16),

            //Discount Code
            const Text(
              'Discount Code',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 8),

            // Input field for discount
            TextField(
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.grey[200],
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(6)),
                contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10) ,
                hintText: 'Enter discount code',
              ),
            ),

            const SizedBox(height: 20),

            // Total Summary
            Container(
              padding: const EdgeInsets.all(12),

              decoration: BoxDecoration(
                color: Colors.brown[100],
                borderRadius: BorderRadius.circular(8),
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  const Text(
                    'Total',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  
                  const Divider(),
                  // Item total (from provider)
                  _totalRow('Item', '₱${cart.totalPrice.toStringAsFixed(2)}'),
                  // Fixed shipping fee
                  _totalRow('Shipping Fee', '₱50.00'),
                  // Placeholder discount
                  _totalRow('Discount', '₱00.00'),

                  const Divider(),
                  // Grand total = items + shipping
                  _totalRow('Grand Total', '₱${(cart.totalPrice + 50.00).toStringAsFixed(2)}', isBold: true),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Cancel button
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // TextButton(
                //   onPressed: () {
                //     Navigator.pop(context);
                //   },
                //   child: const Text(
                //     'Cancel',
                //     style: TextStyle(color: Colors.red),
                //     ),
                // ),

                // Proceed payment button
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green[700],
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  ),
                  onPressed: () {
                    // TODO: Add checkout logic here
                  },
                  child: const Text(
                    'Proceed to Payment',
                    style: TextStyle(fontSize: 16, color: Colors.white),
                    ),
                ),
          ],
        ),
        ]
      )
    )
    );
}
}

// _totalRow: private helper widget for total summary rows
Widget _totalRow(String label, String amount, {bool isBold = false}) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 2),

    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,

      children: [
        
        // Item Name
        // Left text (label)
        Text(
          label,
          style: TextStyle(fontWeight: isBold ? FontWeight.bold : FontWeight.normal),
        ),

        // Item Amount
        // Right text (amount)
        Text(
          amount,
          style: TextStyle(fontWeight: isBold ? FontWeight.bold : FontWeight.normal),
        ),
      ],
    ),
  );
}