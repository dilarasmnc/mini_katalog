

class Product {
  final int id;
  final String name;
  final String tagline;
  final String description;
  final double price;
  final String currency;
  final String image;
  final Map<String, dynamic> specs;

  Product({
    required this.id,
    required this.name,
    required this.tagline,
    required this.description,
    required this.price,
    required this.currency,
    required this.image,
    required this.specs
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    final rawPrice = (json['price'] as String)
      .replaceAll('\$', '')
      .replaceAll(',', '')
      .trim();

    return Product(
      id: json['id'] as int, 
      name: json['name'] as String, 
      tagline: json['tagline'] as String? ?? '', 
      description: json['description'] as String, 
      price: double.tryParse(rawPrice) ?? 0.0,
      currency: json['currency'] as String? ?? 'USD', 
      image: json['image'] as String, 
      specs: Map<String, dynamic>.from(json['specs'] as Map? ?? {}),
      );
  }

  String get category {
    final n = name.toLowerCase();
    if (n.contains('iphone')) return 'iPhone';
    if (n.contains('macbook') || n.contains('imac')) return 'Mac';
    if (n.contains('ipad')) return 'iPad';
    if (n.contains('watch')) return 'Watch';
    if (n.contains('airpods')) return 'AirPods';
    if (n.contains('homepod')) return 'HomePod';
    if (n.contains('vision')) return 'Vision';
    return 'Diğer';
  }

  String get formattedPrice => '\$$price';

}