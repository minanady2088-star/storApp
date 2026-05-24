class ProductModel {
  final dynamic id;
  final String title;
  final double price;
  final String description;
  final String image;
  final RatingModel rating;
  final String category;

  ProductModel({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.image,
    required this.category,
    required this.rating,
  });

  factory ProductModel.fromJson(jsonData) {
    return ProductModel(
      id: jsonData['id'],
      title: jsonData['title'],
      price: jsonData['price'] is String
          ? double.parse(jsonData['price'])
          : jsonData['price']?.toDouble(),
      description: jsonData['description'],
      image: jsonData['image'],
      category: jsonData['category'],
      rating: jsonData['rating'] == null
          ? RatingModel(count: 0, rate: 0.0)
          : RatingModel.fromJson(jsonData['rating']),
    );
  }
}

class RatingModel {
  final int count;
  final double rate;
  RatingModel({required this.count, required this.rate});

  factory RatingModel.fromJson(jsonData) {
    return RatingModel(
      count: jsonData['count'],
      rate: jsonData['rate'] is String
          ? double.parse(jsonData['rate'])
          : jsonData['rate']?.toDouble(),
    );
  }
}
