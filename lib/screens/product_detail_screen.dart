import 'package:flutter/material.dart';
import 'package:mini_catalog_app/models/product_model.dart';
import 'package:mini_catalog_app/models/cart_item_model.dart';

class ProductDetailScreen extends StatelessWidget {
  final ProductModel product;
  final List<CartItem> cartItems;
  final Function(ProductModel) onAddToCart;

  const ProductDetailScreen({
    super.key,
    required this.product,
    required this.cartItems,
    required this.onAddToCart,
  });

  @override
  Widget build(BuildContext context) {
    // Specs entries'i alma
    List<MapEntry<String, String>> specEntries = product.specs.entries.toList();

    return Scaffold(
      appBar: AppBar(title: Text('Back'),),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.network(product.image, width: double.infinity, height: 300, fit: BoxFit.cover),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(product.name, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text(product.tagline, style: const TextStyle(fontSize: 18, color: Colors.grey, fontStyle: FontStyle.italic,fontWeight: FontWeight.w600)),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Text("\$${product.price}", style: const TextStyle(fontSize: 24, color: Color.fromARGB(255, 23, 114, 234), fontWeight: FontWeight.bold)),
                      const Spacer(),
                      ElevatedButton(
                          onPressed: () {
                          onAddToCart(product);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("${product.name} added!"), duration: const Duration(seconds: 1)),
                          );
                        },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
                        foregroundColor: Colors.black87,
                        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                        fixedSize: const Size(200, 55),
                      ),
                      child: Center(child: const Text('Add to Cart', style: TextStyle(fontSize: 18))),
                    ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  
                  // Specs bilgileri gösterme
                  Row(
                    children: specEntries.asMap().entries.map((entry) {
                      int index = entry.key;
                      String specKey = entry.value.key;
                      String specValue = entry.value.value;
                      
                      // Renkleri döngü içinde değiştirme
                      Color accentColor = index % 3 == 0 
                          ? const Color(0xFF22ABA4)
                          : index % 3 == 1
                              ? const Color(0xFFF4A460)
                              : const Color(0xFF9370DB);

                      return Expanded(
                        flex: 1,
                        child: Container(
                          margin: const EdgeInsets.symmetric(horizontal: 6),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: accentColor.withValues(alpha: 0.1),
                            border: Border.all(
                              color: accentColor,
                              width: 2,
                            ),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const SizedBox(height: 4),
                              Text(
                                specKey.replaceFirst(specKey[0], specKey[0].toUpperCase()),
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey[600],
                                  fontWeight: FontWeight.w800,
                                ),
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                specValue,
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: accentColor,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 20),
                  Container(
                          margin: const EdgeInsets.symmetric(horizontal: 6),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.blueAccent.withValues(alpha: 0.1),
                            border: Border.all(
                              color: Colors.blueAccent,
                              width: 2,
                            ),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const SizedBox(height: 4),
                              Text(
                                'Description',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey[600],
                                  fontWeight: FontWeight.w800,
                                ),
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 8),
                              Text(product.description, 
                              style: const TextStyle(
                                fontSize: 16, 
                                fontWeight: FontWeight.bold, 
                                color: Colors.blueAccent),
                                ),
                            ],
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