/// Model layanan eyelash (data dari REST API).
class ServiceItem {
  final int id;
  final String name;
  final String category;
  final String tagline;
  final String description;
  final int price;
  final String? imageUrl;

  const ServiceItem({
    required this.id,
    required this.name,
    required this.category,
    required this.tagline,
    required this.description,
    required this.price,
    this.imageUrl,
  });

  factory ServiceItem.fromJson(Map<String, dynamic> json) {
    return ServiceItem(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      category: json['category'] as String,
      tagline: (json['tagline'] as String?) ?? '',
      description: (json['description'] as String?) ?? '',
      price: (json['price'] as num).toInt(),
      imageUrl: json['image_url'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'category': category,
        'tagline': tagline,
        'description': description,
        'price': price,
        'image_url': imageUrl,
      };
}
