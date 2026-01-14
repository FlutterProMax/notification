class Product{
  final String title;
  final String description;
  final double rating;
  final String thumbnail;
  final double price;

  Product({
    required this.title,
    required this.description,
    required this.rating,
    required this.thumbnail,
    required this.price
  });

  factory Product.fromJson(Map<String, dynamic> json){
    return Product(
        title: json['title'],
        description: json['description'],
        rating: json['rating'],
        thumbnail: json['thumbnail'],
        price: json['price']
    );
  }
}