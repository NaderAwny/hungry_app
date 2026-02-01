class Productmodel {
  int id;
  String? name;
  String? description;
  String? image;
  String price;
  String? rating;
  Productmodel({
    required this.id,
    this.name,
    this.image,
    required this.price,
    this.description,
    this.rating,
  });

  factory Productmodel.fromJson(Map<String, dynamic> json) {
    return Productmodel(
      name: json['name'] ?? "",
      id: json['id'] ?? "",
      image: json['image'] ?? "",
      description: json['description'],
      price: json['price'] ?? "",
      rating: json['rating'],
    );
  }
}
