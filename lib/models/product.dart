class Product {
  final int id;
  final String name;
  final String category;
  final String image;
  final String description;
  final double price;
  final double oldPrice;
  final double rating;
  final int reviews;
  final List<String> sizes;
  final List<String> colors;
  final bool isNew;
  final bool isPopular;

  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.image,
    required this.description,
    required this.price,
    required this.oldPrice,
    required this.rating,
    required this.reviews,
    required this.sizes,
    required this.colors,
    this.isNew = false,
    this.isPopular = false,
  });
}
