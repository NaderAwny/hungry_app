class Toppingmodel {
  int? id;
  String? name;
  String? image;
  Toppingmodel({this.id, this.name, this.image});

  factory Toppingmodel.fromJson(Map<String, dynamic> json) {
    return Toppingmodel(
      name: json['name'] ?? "",
      id: json['id'] ?? "",
      image: json['image'] ?? "",
    );
  }
}
