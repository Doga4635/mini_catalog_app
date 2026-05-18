class ProductModel {
  final int id;
  final String name;
  final String tagline;
  final double price;
  final String description;
  final String currency;
  final String image;
  final Map<String, String> specs; // Ürün özellikleri (chip, display, battery, vb.)

  ProductModel({
    required this.id,
    required this.name,
    required this.tagline,
    required this.price,
    required this.description,
    required this.currency,
    required this.image,
    required this.specs,
  });

  // JSON'dan ProductModel nesnesi oluşturmak için factory constructor
  factory ProductModel.fromJson(Map<String, dynamic> json) {
    // Price'ı string'ten double'a çevir
    String priceStr = json['price'] ?? '0';
    priceStr = priceStr.replaceAll('\$', '').replaceAll(',', '');
    double price = double.tryParse(priceStr) ?? 0.0;

    // Specs'i Map<String, String> olarak alma
    Map<String, String> specs = {};
    if (json['specs'] is Map) {
      (json['specs'] as Map).forEach((key, value) {
        specs[key.toString()] = value.toString();
      });
    }

    return ProductModel(
      id: json['id'],
      name: json['name'] ?? 'No Name',
      tagline: json['tagline'] ?? '',
      price: price,
      description: json['description'] ?? '',
      currency: json['currency'] ?? 'USD',
      image: json['image'] ?? 'https://wantapi.com/assets/banner.png',
      specs: specs,
    );
  }
}