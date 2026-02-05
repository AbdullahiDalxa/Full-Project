import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

// 🛒 Cart service (global – very simple)
class CartService {
  static final List<Map<String, dynamic>> items = [];

  static void add(Map<String, dynamic> product) {
    final index = items.indexWhere((p) => p['_id'] == product['_id']);
    if (index >= 0) {
      items[index]['qty'] += 1;
    } else {
      items.add({...product, 'qty': 1});
    }
  }
}

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  bool loading = true;
  String error = '';
  List products = [];
  @override
  void initState() {
    super.initState();
    fetchProducts();
  }
  Widget productCard(Map<String, dynamic> p) {
  return Card(
    elevation: 4,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // IMAGE
        Expanded(
          child: ClipRRect(
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(12),
            ),
            // Line 51 u bedel sidan:
child: Image.network(
  p['image'] != null 
      ? "http://localhost:5000${p['image']}" // Halkan ayaa cinwaanka server-ka lagu darayaa
      : 'https://via.placeholder.com/300x300.png',
  width: double.infinity,
  fit: BoxFit.cover,
  errorBuilder: (context, error, stackTrace) {
     return const Icon(Icons.broken_image, size: 50);
  },
),
          ),
        ),

        Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                p['name'],
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Text('\$${p['price']}'),
              const SizedBox(height: 6),

              SizedBox(
  width: double.infinity,
  child: ElevatedButton(
    onPressed: () {
      // ✅ Halkan ku dar function-ka lagu darayo cart-ka
      CartService.add(Map<String, dynamic>.from(p)); 
      
      // Waxaan ku daraynaa fariin yar (SnackBar) si uu qofku u ogaado in wax lagu daray
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${p['name']} added to cart!'),
          duration: const Duration(seconds: 1),
        ),
      );
    },
    child: const Text('Add to Cart'),
  ),
),
            ],
          ),
        ),
      ],
    ),
  );
}

  Future<void> fetchProducts() async {
    try {
      final res = await http.get(
        Uri.parse('http://localhost:5000/api/products'),
      );

      if (res.statusCode == 200) {
        setState(() {
          products = jsonDecode(res.body);
          loading = false;
        });
      } else {
        setState(() {
          error = 'Failed to load products';
          loading = false;
        });
      }
    } catch (_) {
      setState(() {
        error = 'Server error';
        loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Products'),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {
              Navigator.pushNamed(context, '/cart');
            },
          ),
        ],
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : error.isNotEmpty
              ? Center(child: Text(error))
              : GridView.builder(
  padding: const EdgeInsets.all(16),
  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: 3, // 👈 3 product hal row
    crossAxisSpacing: 16,
    mainAxisSpacing: 16,
    childAspectRatio: 0.75, // qaab qurux badan
  ),
  itemCount: products.length,
  itemBuilder: (context, index) {
    final p = products[index];
    return productCard(p);
  },
),
    );
  }
}