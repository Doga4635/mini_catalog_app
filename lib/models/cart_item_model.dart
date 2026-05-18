import 'package:mini_catalog_app/models/product_model.dart';

class CartItem {
  final ProductModel product;
  int quantity;

  CartItem({
    required this.product,
    this.quantity = 1,
  });

  // Toplam fiyat (ürün fiyatı * miktar)
  double get totalPrice => product.price * quantity;

  // Miktarı arttır
  void incrementQuantity() {
    quantity++;
  }

  // Miktarı azalt
  void decrementQuantity() {
    if (quantity > 1) {
      quantity--;
    }
  }
}
