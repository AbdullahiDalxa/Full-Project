import 'package:flutter/material.dart';
import 'product_list_screen.dart'; 

class OrderScreen extends StatelessWidget {
  const OrderScreen({super.key});

  // Xisaabinta wadarta guud (Total)
  double get totalPrice {
    double total = 0;
    // Waxaan u sheegaynaa Flutter inuu u tixgeliyo alaabta Map<String, dynamic>
    for (var item in CartService.items.cast<Map<String, dynamic>>()) {
      final price = item['price'] is String
          ? double.tryParse(item['price']) ?? 0
          : (item['price'] as num).toDouble();

      total += price * (item['qty'] ?? 1);
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    // Ka soo qaado liiska alaabta CartService
    final List<Map<String, dynamic>> cartItems = 
        CartService.items.cast<Map<String, dynamic>>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Order'),
      ),
      body: cartItems.isEmpty
          ? const Center(
              child: Text(
                'Cart is empty',
                style: TextStyle(fontSize: 18),
              ),
            )
          : Column(
              children: [
                // 🛒 Bandhigga alaabta ku jirta Cart-ka
                Expanded(
                  child: ListView.builder(
                    itemCount: cartItems.length,
                    itemBuilder: (context, index) {
                      final item = cartItems[index];

                      final price = item['price'] is String
                          ? double.tryParse(item['price']) ?? 0
                          : (item['price'] as num).toDouble();

                      return Card(
                        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        child: ListTile(
                          leading: item['image'] != null
                              ? Image.network(
                                  "http://localhost:5000${item['image']}", // Server URL
                                  width: 50,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) => 
                                      const Icon(Icons.broken_image),
                                )
                              : const Icon(Icons.image_not_supported),
                          title: Text(item['name'] ?? 'Product'),
                          subtitle: Text('Qty: ${item['qty']}'),
                          trailing: Text(
                            '\$${(price * (item['qty'] ?? 1)).toStringAsFixed(2)}',
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                      );
                    },
                  ),
                ),

                // 💰 Qaybta Total-ka iyo Button-ka Place Order
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: const BoxDecoration(
                    border: Border(top: BorderSide(color: Colors.grey)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Total:', 
                            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                          Text('\$${totalPrice.toStringAsFixed(2)}',
                            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.green)),
                        ],
                      ),
                      const SizedBox(height: 12),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          backgroundColor: Colors.blueAccent,
                        ),
                        onPressed: () {
                          // 1. Faaruji Cart-ka maadaama la dalbaday
                          CartService.items.clear();

                          // 2. Tus fariin ah in dalabku guulaystay
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Order placed successfully!'),
                              backgroundColor: Colors.green,
                              duration: Duration(seconds: 2),
                            ),
                          );

                          // 3. Ku celi Products Screen
                          Navigator.pop(context); 
                        },
                        child: const Text('Place Order', 
                          style: TextStyle(fontSize: 18, color: Colors.white)),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}