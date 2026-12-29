class Product {
  const Product({
    required this.id,
    required this.title,
    required this.price,
    required this.rating,
    required this.thumbnail,
  });

  final int id;
  final String title;
  final double price;
  final double rating;
  final String thumbnail;
}

class Book extends Product {
  const Book({
    required this.pages,
    required super.id,
    required super.title,
    required super.price,
    required super.rating,
    required super.thumbnail,
  });

  final int pages;
}
