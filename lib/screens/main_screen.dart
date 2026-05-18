import 'package:flutter/material.dart';
import 'package:mini_catalog_app/models/product_model.dart';
import 'package:mini_catalog_app/models/cart_item_model.dart';
import 'package:mini_catalog_app/screens/cart_screen.dart';
import 'package:mini_catalog_app/screens/product_detail_screen.dart';
import 'package:mini_catalog_app/services/api_service.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key, required this.title});

  final String title;

  @override
  MainScreenState createState() => MainScreenState();
}

class MainScreenState extends State<MainScreen> {
  final List<CartItem> productsInCart = [];
  
  // Filtrelemeler için listeler
  List<ProductModel> allProducts = [];
  List<ProductModel> displayedProducts = [];
  
  bool isDataLoaded = false;
  bool isLoading = true;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    _loadProducts();
  }

  Future<void> _loadProducts() async {
    try {
      final products = await ApiService.getProducts();
      setState(() {
        allProducts = products;
        displayedProducts = products;
        isDataLoaded = true;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        errorMessage = "Error: $e";
        isLoading = false;
      });
    }
  }

  // Sepete ürün ekleme - eğer aynı ürün varsa miktarını arttır
  void addToCart(ProductModel product) {
    setState(() {
      final existingItem = productsInCart.firstWhere(
        (item) => item.product.id == product.id,
        orElse: () => CartItem(product: product, quantity: 0),
      );

      if (existingItem.quantity > 0) {
        existingItem.incrementQuantity();
      } else {
        productsInCart.add(CartItem(product: product, quantity: 1));
      }
    });
  }

  void filterProducts(String query) {
    setState(() {
      displayedProducts = allProducts
          .where((product) =>
              product.name.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Column(
        children: [
          // Arama barı bölümü
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.grey[200],
              ),
              onChanged: (value) => filterProducts(value),
            ),
          ),

          // Ürünlerin gösterildiği bölüm
          Expanded(
            child: isLoading
              ? const Center(child: CircularProgressIndicator())
              : errorMessage != null
                ? Center(child: Text(errorMessage!))
                : displayedProducts.isEmpty
                  ? const Center(child: Text("No products match your search."))
                  : GridView.builder(
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: 0.7,
                      ),
                      itemCount: displayedProducts.length,
                      itemBuilder: (context, index) {
                        return ProductCard(
                          product: displayedProducts[index],
                          onAddToCart: addToCart,                      
                          productsInCart: productsInCart,
                        );
                      },
                    ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        onTap: (int index) {
          if (index == 1) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CartScreen(
          title: "Cart", 
          cartItems: productsInCart,
          onAddToCart: addToCart,
        ),
      ),
    );
  } else if (index == 0) {
    }
  },
  items: const <BottomNavigationBarItem>[
    BottomNavigationBarItem(
      icon: Icon(Icons.explore),
      label: 'Explore',
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.shopping_cart),
      label: 'Cart',

    ),
  ],
),
      
    );
  }
}

class ProductCard extends StatelessWidget {
  final ProductModel product;
  final Function(ProductModel) onAddToCart;
  final List<CartItem> productsInCart;

  const ProductCard({
    super.key,
    required this.product,
    required this.onAddToCart,
    required this.productsInCart,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      color: Colors.grey[400],
      child: InkWell(
        borderRadius: BorderRadius.circular(15),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ProductDetailScreen(
                product: product,
                cartItems: productsInCart,
                onAddToCart: onAddToCart,
              ),
            ),
          );
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
                ),
                child: ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
                  child: Image.network(
                    product.image,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => const Icon(Icons.broken_image),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '\$${product.price}',
                    style: const TextStyle(
                      color: Color.fromARGB(255, 23, 114, 234), 
                      fontWeight: FontWeight.bold,
                      fontSize: 18
                    ),
                  ),
                  Align(
                    alignment: Alignment.bottomRight,
                    child: IconButton(
                      icon: const Icon(
                        Icons.add_shopping_cart,
                        color: Color(0xFF22ABA4),
                        fontWeight: FontWeight.w600,
                        size: 32,
                        ),
                      onPressed: () {
                        // Callback'i çağır
                        onAddToCart(product);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("${product.name} added!"), duration: const Duration(seconds: 1)),
                        );
                      },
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